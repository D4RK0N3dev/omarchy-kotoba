import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Words.js" as Words

// A Japanese word of the day: the word and its reading in the bar, details and
// an example sentence in a card on click. One word a day, no skipping ahead.
BarWidget {
  id: root
  moduleName: "d4rk0n3.kotoba"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  property date today: new Date()
  property bool popupOpen: false
  readonly property var entry: Words.wordFor(root.today)
  // "script" in shell.json: "kanji" (default), "kana" (no kanji; loanwords
  // stay in katakana as usual), or everything in "hiragana" or "katakana".
  readonly property string script: Words.scriptName(root.setting("script", "kanji"))
  readonly property bool kanaScript: script !== "kanji"
  readonly property bool kanaOnly: kanaScript || entry.word === entry.reading
  readonly property string word: Words.write(entry.word, entry.reading, script)

  // Polish follows the shell language; "polish": true or false in the widget's
  // shell.json entry overrides that.
  readonly property bool showPolish: root.setting("polish", strings.baseLanguage === "pl") === true

  // A long word drops its reading so it doesn't run into its neighbours (the
  // popup still has it). "reading": true or false in shell.json overrides that.
  readonly property bool showReading: root.setting("reading",
    root.entry.word.length + root.entry.reading.length <= 10) === true

  function close() { popupOpen = false }

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  // One shot at local midnight; no polling in between.
  Timer {
    id: midnight
    running: true
    interval: Words.msToMidnight(new Date())
    onTriggered: {
      root.today = new Date()
      interval = Words.msToMidnight(new Date())
      restart()
    }
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.kanaOnly || !root.showReading ? root.word : root.entry.word + " " + root.entry.reading
    tooltipText: strings.t("tooltip").arg(root.entry.romaji).arg(root.showPolish ? root.entry.pl : root.entry.en)
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.LeftButton) root.popupOpen = !root.popupOpen
    }
  }

  PopupCard {
    id: popup
    anchorItem: root
    bar: root.bar
    owner: root
    open: root.popupOpen
    contentWidth: popup.fittedContentWidth(Style.space(320))
    contentHeight: popup.fittedContentHeight(column.implicitHeight)

    Column {
      id: column
      width: parent.width
      spacing: Style.space(6)

      Text {
        textFormat: Text.PlainText
        text: strings.t("title").arg(root.entry.day).arg(root.entry.total)
        color: Commons.Color.popups.text
        opacity: 0.6
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
      }
      Text {
        textFormat: Text.PlainText
        text: root.word
        color: Commons.Color.accent
        font.family: Style.font.family
        font.pixelSize: Style.font.displayLarge
      }
      Text {
        textFormat: Text.PlainText
        text: root.kanaOnly ? root.entry.romaji : root.entry.reading + "  ·  " + root.entry.romaji
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.subtitle
      }
      Text {
        visible: root.showPolish
        width: parent.width
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: strings.t("polish") + ": " + root.entry.pl
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.body
      }
      Text {
        width: parent.width
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: strings.t("english") + ": " + root.entry.en
        color: Commons.Color.popups.text
        opacity: 0.75
        font.family: Style.font.family
        font.pixelSize: Style.font.body
      }
      Item { width: 1; height: Style.space(4) }
      Text {
        textFormat: Text.PlainText
        text: strings.t("example")
        color: Commons.Color.popups.text
        opacity: 0.6
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
      }
      Text {
        width: parent.width
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: Words.write(root.entry.example, root.entry.exampleReading, root.script)
        color: Commons.Color.accent
        font.family: Style.font.family
        font.pixelSize: Style.font.subtitle
      }
      Text {
        visible: !root.kanaScript
        width: parent.width
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: root.entry.exampleReading
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.body
      }
      Text {
        width: parent.width
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: root.entry.exampleRomaji
        color: Commons.Color.popups.text
        opacity: 0.75
        font.family: Style.font.family
        font.pixelSize: Style.font.body
      }
      Text {
        width: parent.width
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: root.showPolish ? root.entry.examplePl : root.entry.exampleEn
        color: Commons.Color.popups.text
        opacity: 0.75
        font.family: Style.font.family
        font.pixelSize: Style.font.body
      }
    }
  }
}
