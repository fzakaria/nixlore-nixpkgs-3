From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeDesktopItem incorrectly requires GenericName
Date: Tue, 22 Nov 2016 00:27:40 +0000
Message-ID: <20624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20624
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[The spec](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s05.html) says that Desktop Entries are not required to have a GenericName key. However, the handy [makeDesktopItem](https://github.com/NixOS/nixpkgs/blob/a80cacd3ec8582bf3236fcd5031b0715358b3c82/pkgs/build-support/make-desktopitem/default.nix) function requires that it be specified. 

## Technical details

* System: NixOS: `17.03.git.322f5e5 (Gorilla)`
* Nix version:  `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"16.09.877.5b08a40"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20624
