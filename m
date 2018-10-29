From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update library function "docstrings" for nixdoc generation
Date: Mon, 29 Oct 2018 09:49:51 +0000
Message-ID: <49383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49383
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This extracts the changes to documentation comments that previously were in #49275 into a new pull-request. These changes should be backportable to 18.09.

Please see the other PR for more discussion, background information and examples of rendered documentation.

Files covered:

* `lib/lists.nix`
* `lib/strings.nix`
* `lib/trivial.nix`
* `lib/debug.nix`
* `lib/options.nix`

cc: @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49383
base-commit: b4c7ff59f19fea9f75dae8a18677ee8021119b84
