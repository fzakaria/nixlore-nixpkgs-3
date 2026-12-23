From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudlog: 3.1.0 -> 3.2.0
Date: Wed, 23 Dec 2026 19:28:24 +0000
Message-ID: <606586.patch.3a35906220cd@nixpkgs.nixlore.dev>
In-Reply-To: <606586@nixpkgs.nixlore.dev>
References: <606586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606586/commits/3a35906220cd0990f5b87437a67d65a307bfc179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudlog/package.nix b/pkgs/by-name/cl/cloudlog/package.nix
index 997a6855387b..bb0a80ae213f 100644
--- a/pkgs/by-name/cl/cloudlog/package.nix
+++ b/pkgs/by-name/cl/cloudlog/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "cloudlog";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "magicbug";
     repo = "Cloudlog";
     rev = version;
-    hash = "sha256-pBePWmnkmp4LH3L4dbWv1IF1vBZdrJoKkWeqT5yN4uQ=";
+    hash = "sha256-1A8ebADdscXD3DzKfXelcvVX5/PZs1xtLIVCdvL9AMM=";
   };
 
   postPatch = ''
