From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble importing / exporting in Zotero
Date: Tue, 01 Nov 2016 10:45:24 +0000
Message-ID: <20049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20049
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Zotero starts, but I cannot use it effectively.

When I try to import stuff (either from file or the clipboard), an error dialog shows up: 

> The selected file is not in a supported format.

When I try to export a library, the dropdown menu of the format appears to be empty.

CC @ttuegel 

### Steps to reproduce

* Include `pkgs.zotero` in `environment.systemPackages` 

## Technical details

* System: NixOS 17.03.git.a06e649 (Gorilla)
* Nix version: 1.11.4
* Nixpkgs version: 16.09pre90254.6b20d5b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20049
