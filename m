From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updates 18.09 release notes for release.
Date: Mon, 01 Oct 2018 02:50:44 +0000
Message-ID: <47575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47575
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the release notes, as per the [release process](https://nixos.org/nixos/manual/index.html#release-process).

Adding:

 * The list of modules.
 * Version changes.

In addition to minor phrasing changes. Please nit pick, but think about bikeshedding.

We would be left with adding the release date once the release is made.

###### Things done

 * ✔️ `make format`
 * ✔️ `nix-build nixos/release.nix -A manual.x86_64-linux`

* * *

cc @vcunat @edolstra 
also cc @grahamc (documentation change)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47575
base-commit: 7af39cb9b8f88d7f2658a0ce3608371dc99056b6
