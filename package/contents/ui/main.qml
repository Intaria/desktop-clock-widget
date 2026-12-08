import QtQml 2.15
import QtQuick 2.0
import QtQuick.Layouts 1.0
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasma5support as Plasma5Support

PlasmoidItem {
    id: root

    // setting background as transparent with a drop shadow
    Plasmoid.backgroundHints: PlasmaCore.Types.ShadowBackground | PlasmaCore.Types.ConfigurableBackground

    property date now: new Date()

    // setting preferred size
    preferredRepresentation: fullRepresentation
    fullRepresentation: Item {

        // applet default size
        Layout.minimumWidth: container.implicitWidth
        Layout.minimumHeight: container.implicitHeight
        Layout.preferredWidth: Layout.minimumWidth
        Layout.preferredHeight: Layout.minimumHeight

        // Updating time every minute
        Plasma5Support.DataSource {
            id: dataSource
            engine: "time"
            connectedSources: ["Local"]
            intervalAlignment: Plasma5Support.Types.AlignToMinute
            interval: 60000

            onDataChanged: {
                var local = dataSource.data["Local"];
                if (local && local["DateTime"])
                    root.now = local["DateTime"];
            }
        }

        // Main Content
        Column {
            id: container

            // Column settings
            anchors.centerIn: parent
            spacing: 5

            // The day ("Tuesday", "Wednesday" etc..)
            PlasmaComponents.Label {
                id: display_day

                // visible
                visible: plasmoid.configuration.show_day
                text: root.now.toLocaleString(Qt.locale(), "dddd").toUpperCase()

                // font settings
                font.pixelSize: plasmoid.configuration.day_font_size
                font.letterSpacing: plasmoid.configuration.day_letter_spacing
                font.family: plasmoid.configuration.font_family || Qt.application.font.family
                color: plasmoid.configuration.day_font_color
                anchors.horizontalCenter: parent.horizontalCenter
                horizontalAlignment: Text.AlignHCenter
            }

            // The Date
            PlasmaComponents.Label {
                id: display_date

                // visible
                visible: plasmoid.configuration.show_date
                text: root.now.toLocaleString(Qt.locale(), plasmoid.configuration.date_format).toUpperCase()

                // font settings
                font.pixelSize: plasmoid.configuration.date_font_size
                font.letterSpacing: plasmoid.configuration.date_letter_spacing
                font.family: plasmoid.configuration.font_family || Qt.application.font.family
                color: plasmoid.configuration.date_font_color
                anchors.horizontalCenter: parent.horizontalCenter
                horizontalAlignment: Text.AlignHCenter
            }

            // The Time
            PlasmaComponents.Label {
                id: display_time

                // visible
                visible: plasmoid.configuration.show_time
                text: plasmoid.configuration.time_character + " " + Qt.formatTime(root.now, plasmoid.configuration.use_24_hour_format ? "hh:mm" : "hh:mm AP") + " " + plasmoid.configuration.time_character

                // font settings
                font.pixelSize: plasmoid.configuration.time_font_size
                font.family: plasmoid.configuration.font_family || Qt.application.font.family
                color: plasmoid.configuration.time_font_color
                font.letterSpacing: plasmoid.configuration.time_letter_spacing
                anchors.horizontalCenter: parent.horizontalCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
}
