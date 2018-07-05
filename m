From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Thu, 05 Jul 2018 13:41:20 +0000
Message-ID: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is like #43017 (fix for #42069), but:

1. Rebased onto master (now with GHC 8.6)
2. Does only the bare minimum, only moves packages to individual outputs.

I am still not sure what to do with ghcjs (and whether anything needs to be done at all).

@Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43070
base-commit: 59b3ce28947b7841759b8ba9f36e61d142cf23b3
