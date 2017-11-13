From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: fixup bootstrap tools
Date: Mon, 13 Nov 2017 00:29:43 +0000
Message-ID: <31577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31577
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello.src is now an IPFS thing so we need to use .srcTarball for the test.

should fix stdenvBootstrapTools.x86_64-darwin.test that is currently blocking nixpkgs-unstable:

https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31577
base-commit: 6f13844bfd61d6b777b3de79b680a18fd1db2dda
