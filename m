From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenroom: 5.38.1 -> 6.0.0
Date: Fri, 01 Jan 2027 14:40:24 +0000
Message-ID: <610172.patch.452eb2a02bc3@nixpkgs.nixlore.dev>
In-Reply-To: <610172@nixpkgs.nixlore.dev>
References: <610172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610172/commits/452eb2a02bc3c4be8839d09cf6e8ea3202c97254
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenroom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zenroom/package.nix b/pkgs/by-name/ze/zenroom/package.nix
index d49e0ceec30c..fc50d085318a 100644
--- a/pkgs/by-name/ze/zenroom/package.nix
+++ b/pkgs/by-name/ze/zenroom/package.nix
@@ -30,13 +30,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenroom";
-  version = "5.38.1";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "dyne";
     repo = "Zenroom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FDGIMeWzhHSLsVUAH/y3cgJbkXzzX3yiHjXeSL2xnto=";
+    hash = "sha256-nuW9flFbV+Fy85l/TJDdXyeUVTOt8WBJt4oaDj2iF1E=";
     postFetch = ''
       # conflict on case-insensitive filesystems
       pushd $out/docs/examples/zencode_cookbook/cookbook_when
