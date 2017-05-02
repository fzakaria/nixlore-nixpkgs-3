From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Borderlands 2 crashes when trying to download hotfix
Date: Tue, 02 May 2017 16:53:39 +0000
Message-ID: <25443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25443
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Before entering the game it tries to download hotfix data, and crashes. I think this is it https://wiki.archlinux.org/index.php/Steam/Game-specific_troubleshooting#Logging_into_SHiFT but solutions from there doesn't work. Game works fine if launch it in offline mode


### Steps to reproduce
`nix-env -i steam`
Launch steam, log in, download borderlands 2 and launch it


## Technical details

* System: NixOS: 17.03.1082.4aab5c5798 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.1082.4aab5c5798

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25443
