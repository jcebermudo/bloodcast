# Bloodcast

A fast, lightweight keyboard launcher for macOS, written in [Blood](https://blood-lang.org).

<img src="docs/screenshot.png" alt="Bloodcast showing a search field and a list of commands" width="560">

## Install

You need an Apple Silicon Mac with macOS 15 or later, Xcode Command Line Tools and [Blood 0.0.25](https://github.com/anomalyco/blood#get-started).
From this folder, run:

```sh
sh make-app.sh
open build/Bloodcast.app
```

## Use

Press **Option+Space**, type, then press **Return**.

| Type | To |
|---|---|
| `safari` | open an app |
| `12*7` or `10 km to mi` | get an answer and copy it |
| `clipboard` | find something you copied |
| `snippets` | copy saved text |
| `find files` | open a file in your home folder |
| `lock`, `sleep`, `mute`, `dark` | run a system command |
| anything else | search the web |

| Key | Does |
|---|---|
| Up / Down | move |
| Cmd+1 to Cmd+8 | run that row |
| Escape | clear, go back or hide |

macOS asks for permission the first time some system commands run.

## Customize

Run **Edit Links and Snippets** in Bloodcast to edit its config file:

```json
{
  "links": [
    { "name": "GitHub", "value": "https://github.com" },
    { "name": "Search the Web", "value": "https://duckduckgo.com/?q={query}" }
  ],
  "snippets": [
    { "name": "Email sign-off", "value": "Thanks, talk soon!" }
  ]
}
```

A link with `{query}` searches for whatever you type. Changes load the next time you open the panel.

## Privacy

Clipboard history stays in memory and is cleared when you quit. Items marked private by password managers are skipped.
Bloodcast itself makes no network requests.

## Develop

```sh
blood test .
```
