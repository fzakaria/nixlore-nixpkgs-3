From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env should emit an error when the argument is invalid
Date: Sun, 14 Jun 2015 19:05:22 +0000
Message-ID: <8329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8329
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do, for example, `nix-env -e aoeuoaeuoeuaeo`, nothing is printed to stderr. Instead, I should get an error message telling me that `aoeuoaeuoeuaeo` is not a recognized derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8329
