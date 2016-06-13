From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emscripten toolchain
Date: Mon, 13 Jun 2016 12:24:42 +0000
Message-ID: <16208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16208
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# status

THIS MAJORED NOW INTO A PULL REQUEST
# what is this?

this branch contains a emscripten based toolchain for nix.

`nix-env -I nixpkgs=. -f default.nix -iA emscriptenPackages.libz && nix-env -I nixpkgs=. -f default.nix -iA emscriptenPackages.json_c  &&  nix-env -I nixpkgs=. -f default.nix -iA emscriptenPackages.libxml2 &&  nix-env -I nixpkgs=. -f default.nix -iA emscriptenPackages.xmlmirror`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16208
base-commit: 5efa4f801dfe437fbf1564dda565ed4cb85b3c91
