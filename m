From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asn1scc: 4.9.193.0 -> 4.9.230.0
Date: Thu, 17 Dec 2026 09:15:17 +0000
Message-ID: <603599.patch.cbf984a91e28@nixpkgs.nixlore.dev>
In-Reply-To: <603599@nixpkgs.nixlore.dev>
References: <603599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603599/commits/cbf984a91e2882b7d61bf34aa0136a2136b9b29c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asn1scc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asn1scc/package.nix b/pkgs/by-name/as/asn1scc/package.nix
index da3d11073a41..701acca14c6d 100644
--- a/pkgs/by-name/as/asn1scc/package.nix
+++ b/pkgs/by-name/as/asn1scc/package.nix
@@ -10,13 +10,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "asn1scc";
-  version = "4.9.193.0";
+  version = "4.9.230.0";
 
   src = fetchFromGitHub {
     owner = "esa";
     repo = "asn1scc";
     tag = finalAttrs.version;
-    hash = "sha256-czIwSCdUkySDy+asyNi4jErfrpitDjLS84FIQARh1PE=";
+    hash = "sha256-XemQDlLGbh8An5YMLC6m8xlqUiLfJPw7Mb2BuYjynAo=";
   };
 
   nativeBuildInputs = with pkgs; [ jre ];
