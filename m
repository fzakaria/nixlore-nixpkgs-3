From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/reviewing-contributions: fix build error
Date: Tue, 20 Nov 2018 02:48:40 +0000
Message-ID: <50820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50820
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression from #50674. Section IDs cannot contain spaces.

###### Motivation for this change

https://hydra.nixos.org/build/84345439

Tested fix with a local `nix-build`, fails at HEAD, works after this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50820
base-commit: a041dc8ab71fc8f68dbee689453c1087ab424210
