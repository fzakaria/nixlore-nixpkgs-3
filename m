From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome3 Activities window crashes
Date: Fri, 06 Feb 2015 04:02:16 +0000
Message-ID: <6191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6191
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gnome3 activities window crashes randomly (i.e. not every time) but frequently. Occasionally this results in a broken session with undecorated windows and no Gnome shell. This is a fresh NixOS install on a new Thinkpad Y50-70 UHD.

X.0.log: https://gist.github.com/eamsden/1740508003759572f80f
journalctl -b | grep gnome: https://gist.github.com/eamsden/016852973799db9758d3

In particular the journalctl line

```
gnome-session-wrapped[2548]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
```

seems relevant.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6191
