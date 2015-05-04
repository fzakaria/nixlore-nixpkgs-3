From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix #7279, attribute interpreterName missing
Date: Mon, 04 May 2015 13:17:05 +0000
Message-ID: <7691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7691
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: attribute ‘interpreterName’ missing, at "[..]/pkgs/development/web/nodejs/build-node-package.nix":7:16
when doing nix-env -qa
Fix #7279

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7691
base-commit: 28e49dcb41e5f83107b637dfdacc932925e83ad3
