From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Build haddock for transformers-compat
Date: Mon, 08 Jul 2013 20:16:17 +0000
Message-ID: <732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/732
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this and it builds, the built docs seems to be minimal, but OK.  Maybe this was needed in old times to cover for some other bugs?  Nowadays, this is the only package in my quite extensive nix based ghc cabal collection that issues warnings when I do a 'ghc-pkg check'.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/732
base-commit: d7d873fb95af64fda99f66fd0c56b4a7568ddaf2
