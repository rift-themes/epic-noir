import QtQuick
import Rift 1.0
import "../components"

/**
 * Home — Div component test page
 */
FocusScope {
    id: root
    focus: true

    property int initialPlatformIndex: 0
    onInitialPlatformIndexChanged: {
        platformCarousel.currentIndex = initialPlatformIndex
    }
    property var global: Rift.loadStyles(Qt.resolvedUrl("../styles/global.js"))
    property var home: Rift.loadStyles(Qt.resolvedUrl("../styles/home.js"))

    BackgroundColor { color: "#000" }

    RiftCarousel {
        id: platformCarousel
        width: parent.width
        height: parent.height
        focus: true
    
        // Model & data
        model: Rift.platforms
        currentIndex: root.initialPlatformIndex
    
        // Sync carousel index with model (auto-updates secondary display)
        onCurrentIndexChanged: {
            Rift.platforms.currentIndex = currentIndex
        }
    
        Component.onCompleted: {
            Rift.platforms.currentIndex = currentIndex
        }
    
        // Type & layout
        carouselType: "vertical"
        maxItemCount: 1
        itemSizeX: 1
        itemSizeY: 1
    
        // Alignment: centered
        alignment: "center"
    
        // Transform
        itemScale: 1
    
        // Animation
        animationDuration: 500
    
       delegate: Component{
           RiftDiv {
               id: slide
               height: parent.height
               property var modelData
               property bool isSelected
               RiftImg {
                   parent: slide // Relative to the parent
                   src: Qt.resolvedUrl("../img/artwork/" + modelData.name + ".jpg")  
                   anchors.right: parent.right
                   anchors.top: parent.top
                   height: parent.height
                   fillMode: Image.PreserveAspectFit
                   horizontalAlignment: Image.AlignRight
                   z: -1
               }
           
               // Content (on top)
               RiftDiv {
                   className: home.slide
                   height: parent.height
           
                   RiftDiv{
                       className: home.slide__content
                       RiftText{
                           className: global.h3
                           text: (modelData.releaseYear ? modelData.releaseYear + " • " : "") + (modelData.manufacturer || "") 
                       }
                       RiftDiv{
                          className: home.slide__title
                            RiftText{
                                className: global.h1
                                text: modelData.displayName
                            }
                        }
                       RiftText{
                           className: global.h2
                           text: modelData.gameCount+" games"
                       }
                       RiftDiv{
                           className: home.slide__description
                           RiftText{
                               className: global.p
                               text: modelData.description
                           }
                       }
                       RiftImg {
                           className: home.slide__controller
                           src: Rift.assetsPath + "/controllers/" + modelData.name + ".png"
                       }
                   }
               }
           }
       }
    
  
        // Handle activation - navigate to games page
        onItemActivated: function(index) {
            var platform = model.get(index)
            Rift.navigation.push("games", { platform: platform, platformIndex: index })
        }
    }

    RiftCarouselNavigation {
        carousel: platformCarousel
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: screen.aspectType === "16:9" ? 32 : 12
        dotSize: 10
        dotColor: "#555"
        dotActiveColor: "#fff"
    }
}
