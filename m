From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME characters not launcable via GNOME shell
Date: Fri, 03 Nov 2017 00:52:55 +0000
Message-ID: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GNOME Characters does not launch when opened via GNOME Shell (i.e. the overview).  It does however launch via the command line (`gnome-characters`)


### Steps to reproduce

1. Open overview
2. Click to launch gnome characters

it will not launch (no window pops up).  From the journal:

```
Nov 02 22:25:54 vcs org.gnome.Chara[5482]: JS LOG: Missing GSettings schema org.gnome.Characters
```

However, if you launch it via the terminal it will work:

1. Open terminal emulator
2. Type `gnome-characters`, press enter

Notice how it has launched successfully.


## Technical details

* System: NixOS 17.09.1880.ac2bb5684c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1880.ac2bb5684c"
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31168
