From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No Info.plist file in application bundle or no NSPrincipalClass in the Info.plist file on MacOS
Date: Wed, 22 Mar 2017 16:22:36 +0000
Message-ID: <24211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24211
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi, I'm finally able to build and compile my haskell project. But I got the following error:

`2017-03-22 21:07:20.683 frontend[79041:2235329] No Info.plist file in application bundle or no NSPrincipalClass in the Info.plist file, exiting`

is there any way to know how to add info.plist to my program? is it in default.nix or else?

### Steps to reproduce

build using webkitgtk-2.4.11

## Technical details

* System: (MacOs)
* Nix version: (run `1.11.7`)
* Nixpkgs version: (17.09pre-git)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24211
