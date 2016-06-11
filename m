From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages: regenerate, add svgo, pin parsoid
Date: Sat, 11 Jun 2016 00:09:00 +0000
Message-ID: <16137.patch.3b24a4b09add@nixpkgs.nixlore.dev>
In-Reply-To: <16137@nixpkgs.nixlore.dev>
References: <16137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16137/commits/3b24a4b09adda5f73a954071f309ec414eb609a5
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages-generated.nix | 9337 ++++++++++++--------
 pkgs/top-level/node-packages.json          |    3 +-
 2 files changed, 5706 insertions(+), 3634 deletions(-)

[nixlore: this patch is 653990 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/3b24a4b09adda5f73a954071f309ec414eb609a5.patch
