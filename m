From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice spadmin cannot be run
Date: Sat, 17 Jun 2017 16:45:04 +0000
Message-ID: <26671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26671
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When attempting to run `spadmin` from the LibreOffice installation, I get the following error:
```
/home/<censored>/.nix-profile/bin/spadmin: line 3: /nix/store/n2lq0rz0zkvypjcxzx8ifib79h2r00sy-libreoffice-5.3.0.3/bin/.spadmin-wrapped: No such file or directory
```
I honestly have no idea what this tool is supposed to do, but if it is included in the package it should run.

### Steps to reproduce

Install either `libreoffice-still` or `libreoffice-fresh` and then run `spadmin`

## Technical details

* System: NixOS: 17.03.899.c87abfae79 (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: "17.09pre108553.0011f9065a"
* Sandboxing enabled: Yes

(Hmmm.... I see that my NixOS version and Nixpkgs version don't match.... I'll have to look into that.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26671
