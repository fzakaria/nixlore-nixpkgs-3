From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shake: add new package
Date: Sun, 16 Aug 2015 19:22:37 +0000
Message-ID: <9283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9283
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

shake is a build tool written in Haskell. Since the build tool is not limited
to haskell projects I took the liberty of putting it in the top-level. Is that
alright ?

shake's default.nix is generated with `cabal2nix cabal://shake > default.nix`
but was missing gcc as a test dependency. Is there a better way to add gcc as a
dependency without having to add it back on the next shake update ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9283
base-commit: d234c64032b00fdb3758b41f1f239d77875f8533
