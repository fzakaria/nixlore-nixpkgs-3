From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: generated package set contains deprecated versions
Date: Tue, 21 Jul 2015 16:13:43 +0000
Message-ID: <8924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8924
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, `stack-9.9.9` was an accidental upload and is marked as deprecated on Hackage. When generating package sets, we should probably pick latest non-deprecated version instead.

Needs fixing in `cabal2nix` but filing here as nixpkgs problem, feel free to migrate (@peti)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8924
