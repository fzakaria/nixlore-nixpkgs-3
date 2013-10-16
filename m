From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cabal packaging: No way to build shared libraries
Date: Wed, 16 Oct 2013 22:25:02 +0000
Message-ID: <1084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1084
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on building a shared library using Haskell, which means I need the ability to link against other Haskell libraries that were compiled with `--enable-shared`.

( cc @peti, @kosmikus )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1084
