From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seqtk: 1.5 -> 1.7
Date: Fri, 01 Jan 2027 19:07:47 +0000
Message-ID: <610253.patch.45347a123b57@nixpkgs.nixlore.dev>
In-Reply-To: <610253@nixpkgs.nixlore.dev>
References: <610253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610253/commits/45347a123b579e072ff46ef9c5ec42a78b564c70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seqtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seqtk/package.nix b/pkgs/by-name/se/seqtk/package.nix
index 362507734e6a..e41fc586fe05 100644
--- a/pkgs/by-name/se/seqtk/package.nix
+++ b/pkgs/by-name/se/seqtk/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seqtk";
-  version = "1.5";
+  version = "1.7";
 
   src = fetchFromGitHub {
     owner = "lh3";
     repo = "seqtk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IQYBs3hUlV9fr8F2SL//houKKEq0nFViq9ulOppRMcM=";
+    hash = "sha256-KVtX/1S4b3g3GVplSuhnMv4L1WjEccZEKOGJSnl29wA=";
   };
 
   buildInputs = [
