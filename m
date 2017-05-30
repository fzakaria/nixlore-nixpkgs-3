From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice doesn't come with the en-us dictionary
Date: Tue, 30 May 2017 12:03:12 +0000
Message-ID: <26234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26234
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When installing LibreOffice, one would expect there to be a default dictionary to handle spell-checking.
There isn't. 

The pkgs has ["# TODO: dictionaries"](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix#L48), put there by @domenkozar, and ["--without-myspell-dicts"](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix#L215), by @viric

## Technical details

* System: Any nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26234
