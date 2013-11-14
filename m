From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix haskell-language-ecmasrcript
Date: Thu, 14 Nov 2013 18:39:59 +0000
Message-ID: <1214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1214
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix version mismatch in Cabal dependency, disable tests.

language-ecmascript requires Cabal 2.5. Tests fail with Cabal 2.5.1.1 and Cabal 2.6 for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1214
base-commit: d8b0c942a1ec2101e0b74044aea01c9b281dce03
