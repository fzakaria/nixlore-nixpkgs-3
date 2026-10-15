From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backintime-common: 1.6.1 -> 1.7.1
Date: Thu, 15 Oct 2026 21:02:33 +0000
Message-ID: <574605.patch.76fc97659d46@nixpkgs.nixlore.dev>
In-Reply-To: <574605@nixpkgs.nixlore.dev>
References: <574605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574605/commits/76fc97659d461dcb6d24ca3ddd68094f52d4b842
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backintime-common/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix
index a51e3d091ef4..acc27c9ee5af 100644
--- a/pkgs/by-name/ba/backintime-common/package.nix
+++ b/pkgs/by-name/ba/backintime-common/package.nix
@@ -39,13 +39,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "backintime-common";
-  version = "1.6.1";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "bit-team";
     repo = "backintime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/33Lx62S/9RcqrfJumE6/o3KnAObBa3DcmuGkcOXIQE=";
+    hash = "sha256-s2TFXAv/qJtb7T6LLSNW4cSjkVhK7spyzlV5/PQLRQc=";
   };
 
   __structuredAttrs = true;
