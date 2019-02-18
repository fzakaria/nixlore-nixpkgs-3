From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow passing compiler options to writeHaskell?
Date: Mon, 18 Feb 2019 13:44:47 +0000
Message-ID: <56000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56000
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

writeHaskell from nixpkgs/pkgs/build-support/writers/default.nix currently does not allow passing options to the compiler (ghc). Is this deliberate (because writeHaskell should be compiler agnostic)?

I find that I often need to compile with -threaded for example in my own nix code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56000
