From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gettext: command not found at `xfce-popup-applicationsmenu --help`
Date: Mon, 02 Oct 2017 20:28:39 +0000
Message-ID: <30033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30033
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

```
$ xtcf4-popup-applicationsmenu --help
/run/current-system/sw/bin/xfce4-popup-applicationsmenu: line 27: gettext: command not found

/run/current-system/sw/bin/xfce4-popup-applicationsmenu: line 28: gettext: command not found
  xfce4-popup-applicationsmenu [...]

/run/current-system/sw/bin/xfce4-popup-applicationsmenu: line 30: gettext: command not found

/run/current-system/sw/bin/xfce4-popup-applicationsmenu: line 31: gettext: command not found
  -p, --pointer   
/run/current-system/sw/bin/xfce4-popup-applicationsmenu: line 32: gettext: command not found
  -h, --help      
/run/current-system/sw/bin/xfce4-popup-applicationsmenu: line 33: gettext: command not found
  -V, --version   
```

## Technical details

* System: 18.03pre116572.9824ca6975 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre116572.9824ca6975"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30033
