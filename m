From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix impurity in HFuse
Date: Sun, 08 Sep 2013 20:27:26 +0000
Message-ID: <948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/948
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This impurity caused hsc2hs to start look into /usr/include in any Cabal
project that depends on HFuse on systems where /usr/include is present.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/948
base-commit: cadc9a03a726face1390269f88d91a7d2b29da2c
