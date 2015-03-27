From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] hackage-packages.nix: re-generate from Hackage state https://github.com/commercialhaskell/all-cabal-files/commit/81d069379a0131fa48cef69046e18cfdcb07c7ef
Date: Fri, 27 Mar 2015 20:06:13 +0000
Message-ID: <7037.patch.c434966fe0f8@nixpkgs.nixlore.dev>
In-Reply-To: <7037@nixpkgs.nixlore.dev>
References: <7037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7037/commits/c434966fe0f81a40b7a7944d4d2ffc38c93293cb
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix      | 2313 ++++++++++++-----
 1 file changed, 1634 insertions(+), 679 deletions(-)

[nixlore: this patch is 406955 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c434966fe0f81a40b7a7944d4d2ffc38c93293cb.patch
