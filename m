From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does hasActiveLibrary disable parallel builds for Haskell packages?
Date: Sun, 08 Mar 2015 04:46:06 +0000
Message-ID: <6709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6709
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/blob/0fd3db4ba1d1d6d3a6108970ef96b24853593414/pkgs/development/haskell-modules/generic-builder.nix#L70

In practice, this just seems to build all Haskell libraries in serial except for the ones that only contain executables. I don't understand why this is necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6709
