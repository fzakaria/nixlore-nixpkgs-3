From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: remove manifest related stuff
Date: Wed, 24 Aug 2016 15:11:13 +0000
Message-ID: <17960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17960
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is just a cleanup.

Not exactly sure what these manifests are but I think they are legacy.

cc @edolstra
###### Things done

`nix-build nixos/release.nix -A tests.installer.simple` passes ✓

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17960
base-commit: b63d68ad831a5a1b029aef20d051188084714635
