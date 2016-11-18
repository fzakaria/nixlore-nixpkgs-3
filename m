From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xournal missing .desktop file
Date: Fri, 18 Nov 2016 02:16:13 +0000
Message-ID: <20510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20510
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[Xournal](http://xournal.sourceforge.net/) is missing a `.desktop file` which means that it won't show up in application lists such as system menus or options for opening files in a file browser.

### Steps to reproduce
```bash
$ nix-env -iA nixos.xournal
<snipped>
$ realpath $(which xournal)
/nix/store/3dycpbajjmpl4wvwjh2hi5f566vhhli3-xournal-0.4.8/bin/xournal
$ find /nix/store/3dycpbajjmpl4wvwjh2hi5f566vhhli3-xournal-0.4.8 | grep desktop
```
## Technical details

* System: `16.09.877.5b08a40 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"16.09.877.5b08a40"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20510
