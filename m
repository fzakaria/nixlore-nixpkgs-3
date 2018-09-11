From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE "Help Center" not working
Date: Tue, 11 Sep 2018 18:55:05 +0000
Message-ID: <46539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46539
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running the virtualbox image for NixOS 18.09, hit this usability issue.

### Steps to reproduce

1. Download the .ova file from
https://releases.nixos.org/nixos/18.09/nixos-18.09beta78.6f3bd5db2f4/nixos-18.09beta78.6f3bd5db2f4-x86_64-linux.ova
2. Start it up in VirtualBox.
3. Once logged in, open the help center from the KDE menu: "Applications" -> "Help Center"
4. Try to open a few pages, resulting in:
```
The requested help file could not be parsed:<br />/run/current-system/sw/share/doc/HTML/en//kcontrol/splashscreen/index.docbook
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46539
