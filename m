From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zotero can't open pdf/open links
Date: Mon, 22 Oct 2018 09:41:08 +0000
Message-ID: <48814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48814
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've installed zotero via nix-env  and met 2 annoying problems:
- `(zotero:2956): WARNING **: Could not launch default application for URI: Operation not supported` => can't click on links
- and 
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
which prevents me from opening pdfs for some reason :/ 

### Steps to reproduce
Install zotero and try to open pdf/click link.


## Technical details

nixos-unstable/sandboxed mode.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48814
