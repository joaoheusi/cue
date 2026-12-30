<p align="center">
  <img src="docs/images/icon.svg" width="128" alt="Cue app icon">
</p>

<h1 align="center">Cue</h1>

<p align="center">Your prompts, clipboard, and menu bar, on cue.</p>

<p align="center">
  <a href="https://github.com/joaoheusi/cue/releases/latest"><img src="https://img.shields.io/github/v/release/joaoheusi/cue" alt="Latest release"></a>
  <a href="https://github.com/joaoheusi/cue/actions/workflows/verify.yml"><img src="https://github.com/joaoheusi/cue/actions/workflows/verify.yml/badge.svg?branch=main" alt="CI status"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-black" alt="macOS 14 or later">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/joaoheusi/cue" alt="MIT license"></a>
</p>

Cue is a native command palette for macOS. Press <kbd>⌥ Space</kbd> in any app to run a saved prompt, find a file, paste something you copied earlier, or move a window. Cue pastes the result into the field you were typing in.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/palette-dark.png">
  <img src="docs/images/palette-light.png" alt="The Cue palette with saved actions on the left and a preview of the selected prompt on the right">
</picture>

## Install

1. Download [Cue.dmg](https://github.com/joaoheusi/cue/releases/latest/download/Cue.dmg) and drag Cue to Applications.
2. Open Cue. It lives in the menu bar.
3. Allow Accessibility when Cue asks, so it can paste into other apps.

Cue needs macOS 14 or later and runs on Apple silicon and Intel. Releases are signed and notarized, and Cue updates itself.

## What it does

- **Actions:** save text you use often and paste it anywhere. Templates can include `{{clipboard}}`, `{{selection}}`, `{{date}}`, `{{time}}`, and questions such as `{{ask: Tone}}`.
- **Claude actions:** run a prompt with your own Anthropic API key, watch the result stream in, and see what changed.
- **Search:** open apps, folders, and files from the same field.
- **Clipboard history:** keep text, links, code, images, and files. Cue also finds text inside images.
- **Window management:** halves, thirds, fourths, sixths, and moves between displays.
- **System commands:** volume, media, appearance, sleep, Trash, and more.
- **Menu bar:** hide the icons you rarely need and show them on demand.
- **Scripts and snippets:** run your own scripts and expand short keywords.

Clipboard history and menu bar hiding are off until you turn them on.

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="docs/images/clipboard-dark.png">
        <img src="docs/images/clipboard-light.png" alt="Clipboard history with text, links, code, an image, and a masked token">
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="docs/images/claude-dark.png">
        <img src="docs/images/claude-light.png" alt="A Claude action fixing grammar, with the changes highlighted">
      </picture>
    </td>
  </tr>
</table>

## Shortcuts

| Default | Opens |
| --- | --- |
| <kbd>⌥ Space</kbd> | Palette |
| <kbd>⌥ ⌘ V</kbd> | Clipboard history |
| <kbd>⌥ ⌘ B</kbd> | Menu bar items |
| <kbd>⌥ ⌘ H</kbd> | Hidden menu bar icons, when hiding is on |

In the palette, <kbd>⌘ K</kbd> lists everything you can do with the selected row. You can change these shortcuts, and give actions, window commands, and system commands their own, in Settings → Shortcuts.

## Scripts and snippets

Cue keeps its data in `~/Library/Application Support/app.cue.launcher`.

- **Scripts:** put them in the `commands` folder. Each one appears in the palette, and Cue copies or shows its output.
- **Snippets:** add them to `snippets.json`:

  ```json
  [
    { "keyword": "today", "expansion": "{date}" },
    { "keyword": "quote", "expansion": "> {clipboard}" }
  ]
  ```

## Privacy

Cue has no accounts, sync, or telemetry. It connects to two places:

| Destination | When | Sends |
| --- | --- | --- |
| `api.anthropic.com` | You run a Claude action or test your key | The action's text and your API key |
| `github.com` | Hourly update check and update downloads | A standard web request with Cue's version, and none of your Cue data |

Scripts you add can make their own connections.

- Clipboard contents are encrypted on disk, with the key in your Keychain.
- Cue skips secure text fields, content marked as concealed, and common password managers.
- When you copy an API key or token on its own and Cue recognizes it, Cue masks it and deletes it after five minutes by default. A key inside longer text is saved like any other text.
- Your Anthropic key is stored in a `.env` file in the data folder by default. You can move it to the Keychain in Settings → Actions.

## Contributing

Bug reports and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) to build Cue from source, and [SECURITY.md](SECURITY.md) to report a vulnerability.

## License

[MIT](LICENSE)
