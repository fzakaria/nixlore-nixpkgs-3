From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstp: 1.0.21 -> 1.0.22
Date: Wed, 16 Dec 2026 16:56:26 +0000
Message-ID: <603270.patch.7470a6b8b5c0@nixpkgs.nixlore.dev>
In-Reply-To: <603270@nixpkgs.nixlore.dev>
References: <603270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603270/commits/7470a6b8b5c000b6fd29723030de2686c8ec2762
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sstp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
index a073f7e2780b..4f5a6799e8be 100644
--- a/pkgs/by-name/ss/sstp/package.nix
+++ b/pkgs/by-name/ss/sstp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sstp-client";
-  version = "1.0.21";
+  version = "1.0.22";
 
   src = fetchFromGitLab {
     owner = "sstp-project";
     repo = "sstp-client";
     tag = finalAttrs.version;
-    hash = "sha256-v+MzsvXJb01lTaYxzWI+v6BVZI4Eh43zNCQ8c6yN5b8=";
+    hash = "sha256-nI5TlDI7X9x7sq+IGi9vmBQw83TpOlVSGSBghhXjqfg=";
   };
 
   postPatch = ''
