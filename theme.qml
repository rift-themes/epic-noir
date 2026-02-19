import QtQuick
import Rift 1.0

/**
 * Playground Theme
 * A development theme for testing Rift components and the grid system
 */
FocusScope {
    id: root
    focus: true

    // Footer customization (read by global RiftFooter in main.qml)
    property color footerBackgroundColor: "#000"
    property color footerTextColor: "#AAAAAA"
    property real footerBackgroundOpacity: 0.85
    property bool footerVisible: true

    // Fonts
    FontLoader { id: fontAcre; source: "fonts/Acre.otf" }
    FontLoader { id: fontBebas; source: "fonts/BebasNeue.otf" }
    FontLoader { id: fontMono; source: "fonts/PTMono-Regular.ttf" }
    property string acre: fontAcre.status === FontLoader.Ready ? fontAcre.name : "sans-serif"
    property string bebas: fontBebas.status === FontLoader.Ready ? fontBebas.name : "sans-serif"
    property string mono: fontMono.status === FontLoader.Ready ? fontMono.name : "monospace"

    // Theme settings for page layouts
    property string homeLayout: Rift.themeSetting("homeLayout") ?? "default"
    property string gamesLayout: Rift.themeSetting("gamesLayout") ?? "default"
    property string gameLayout: Rift.themeSetting("gameLayout") ?? "default"

    // Page transition setting
    property string pageTransition: Rift.themeSetting("pageTransition") ?? "fade"

    // Listen for setting changes
    Connections {
        target: Rift
        function onThemeSettingChanged(key, value) {
            if (key === "homeLayout") root.homeLayout = value
            else if (key === "gamesLayout") root.gamesLayout = value
            else if (key === "gameLayout") root.gameLayout = value
            else if (key === "pageTransition") root.pageTransition = value
        }
    }

    // Background
    Rectangle {
        anchors.fill: parent
        color: "#000"
    }

    // Router handles navigation, page loading, and hot reload
    RiftRouter {
        id: router
        anchors.fill: parent
        focus: true

        // Page transition animation
        transition: root.pageTransition
    }

}
