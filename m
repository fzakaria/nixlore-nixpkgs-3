From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] advancecomp: 2.6 -> 3.0
Date: Fri, 01 Jan 2027 21:24:03 +0000
Message-ID: <610299.patch.45eee7aa2515@nixpkgs.nixlore.dev>
In-Reply-To: <610299@nixpkgs.nixlore.dev>
References: <610299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610299/commits/45eee7aa2515f00be72c5406a48a10e635bd105a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/advancecomp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/advancecomp/package.nix b/pkgs/by-name/ad/advancecomp/package.nix
index 7da02ef792e2..1920bd4cac79 100644
--- a/pkgs/by-name/ad/advancecomp/package.nix
+++ b/pkgs/by-name/ad/advancecomp/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "advancecomp";
-  version = "2.6";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "amadvance";
     repo = "advancecomp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MwXdXT/ZEvTcYV4DjhCUFflrPKBFu0fk5PmaWt4MMOU=";
+    hash = "sha256-y6/bU6QEej7Rup/6/xgpsePlzA2euDPXhN7Y+ItxcY0=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
