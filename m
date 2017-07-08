From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install intellij even though it's present in nixpkgs
Date: Sat, 08 Jul 2017 04:54:09 +0000
Message-ID: <27234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27234
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

intellij is in nixpkgs (see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L14360) and [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/default.nix)). However, I cannot find any package name to install it, nor does any query return any results.

### Steps to reproduce

Run any of these commands:
`nix-env -{qa,i} {intellij,jetbrains,jetbrains.intellij,idea,jetbrains.idea}`

None of them find anything useful for me. All of them seem like reasonable things to search for/try to install, especially from what I'm reading in the scripts linked to in the first section.

## Technical details

* System: NixOS: `nixos-version`, 17.03.1463.81fceb2554 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.03.1463.81fceb2554
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27234
