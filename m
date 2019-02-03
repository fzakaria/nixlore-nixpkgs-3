From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam "browse local files" won't work
Date: Sun, 03 Feb 2019 15:44:55 +0000
Message-ID: <55128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55128
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In my case, steam stdout/err displays
```
/usr/bin/xdg-open: line 810: : command not found
/usr/bin/xdg-open: line 880: qutebrowser: command not found
/usr/bin/xdg-open: line 880: qutebrowser: command not found
xdg-open: no method available for opening '/home/teto/.local/share/Steam/steamapps/common/Into the Breach'

```

### Steps to reproduce
in steam. right click "properties" on a game, then select the "Local files" tab and finally click on "browse local files". 


## Technical details
nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55128
