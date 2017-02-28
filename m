From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage fails to build
Date: Tue, 28 Feb 2017 23:11:20 +0000
Message-ID: <23304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23304
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building `sage` fails with the following error:

http://pastebin.com/CsSb3gcD


### Steps to reproduce

```
nix-shell -p sage
```
## Technical details

* System: 17.03pre99759.f66d782 (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre101839.53a2baa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23304
