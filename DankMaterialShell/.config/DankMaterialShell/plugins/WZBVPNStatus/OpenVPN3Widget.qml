import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

PluginComponent {
    id: root

    property bool connected: false
    property string sessionName: ""

    Process {
        id: vpnCheck
        command: ["openvpn3", "sessions-list"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const out = text
                root.connected = out.indexOf("Client connected") !== -1
                const m = out.match(/Config name:\s*(\S+)/)
                root.sessionName = (root.connected && m) ? m[1] : ""
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: vpnCheck.running = true
    }

    horizontalBarPill: Component {
        Row {
            spacing: Theme.spacingXS
            DankIcon {
                name: root.connected ? "vpn_lock" : "vpn_key_off"
                size: root.iconSize
                color: root.connected ? Theme.primary : Theme.surfaceVariantText
                anchors.verticalCenter: parent.verticalCenter
            }
            StyledText {
                visible: root.sessionName !== ""
                text: root.sessionName
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceText
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    verticalBarPill: Component {
        DankIcon {
            name: root.connected ? "vpn_lock" : "vpn_key_off"
            size: root.iconSize
            color: root.connected ? Theme.primary : Theme.surfaceVariantText
        }
    }
}
