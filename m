From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapraid: 15.2 -> 15.3
Date: Tue, 22 Dec 2026 02:51:35 +0000
Message-ID: <605829.patch.9cbfd93bad32@nixpkgs.nixlore.dev>
In-Reply-To: <605829@nixpkgs.nixlore.dev>
References: <605829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605829/commits/9cbfd93bad320a22fe06f6f4de190e5648979b70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222025135.24DHtj7pr12g6MyB8-Eg7IWHxhPgBTGwyKzeJQjBx1w@z>

---
 pkgs/by-name/sn/snapraid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snapraid/package.nix b/pkgs/by-name/sn/snapraid/package.nix
index a2429ef4574a..450f47db6862 100644
--- a/pkgs/by-name/sn/snapraid/package.nix
+++ b/pkgs/by-name/sn/snapraid/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snapraid";
-  version = "15.2";
+  version = "15.3";
 
   src = fetchFromGitHub {
     owner = "amadvance";
     repo = "snapraid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KCidpX5MWjHW4i9Lhtyvglg0uVJktcL6kWJyMPXnF7U=";
+    hash = "sha256-sKjbc5e5g9fM09qZt3kzElJ/mNDagEvMrs8Ci3Dl+2M=";
   };
 
   env.VERSION = finalAttrs.version;
