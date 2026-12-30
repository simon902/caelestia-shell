pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Widgets
import Caelestia.Multimedia

IconImage {
    id: root

    required property color colour

    // VisualAnalyser requests the same icon on the main thread, and Qt's shared icon
    // cache isn't thread safe, so loading it asynchronously can crash
    asynchronous: false

    layer.enabled: true
    layer.effect: Colouriser {
        sourceColor: analyser.dominantColour
        colorizationColor: root.colour

        VisualAnalyser {
            id: analyser

            source: root.source
        }
    }
}
