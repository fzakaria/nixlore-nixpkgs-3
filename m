From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix failing 3 tests on darwin/unstable
Date: Sun, 15 Jul 2018 17:53:48 +0000
Message-ID: <43574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43574
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal2nix` doesn't build on darwin right now, apparently because a few `.nix` files in the tests need to be updated? It actually compiles fine, but just fails on the tests:

https://gist.github.com/0664c444cf775504504db673760ac141

Ping @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43574
