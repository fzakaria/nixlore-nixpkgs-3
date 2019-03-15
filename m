From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/nginx: support h2c"
Date: Fri, 15 Mar 2019 13:33:16 +0000
Message-ID: <57694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57694
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#55192

Fixes https://github.com/NixOS/nixpkgs/issues/57324 for now

We don't want to cause everyones nginx servers to fail, this problem should be fixed before we attempt to merge #55192 again

Ping @w4 @dhess @Izorkin @ArdaXi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57694
base-commit: a9bbf7b44fd2871eb9d39d4fd9d4c20d1b4d59da
