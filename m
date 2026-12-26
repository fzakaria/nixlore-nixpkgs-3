From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrpn: 07.40 -> 07.42
Date: Sat, 26 Dec 2026 18:40:01 +0000
Message-ID: <607729.patch.203896a1935b@nixpkgs.nixlore.dev>
In-Reply-To: <607729@nixpkgs.nixlore.dev>
References: <607729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607729/commits/203896a1935b65de69a879e1237afb24d332208b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrpn/package.nix b/pkgs/by-name/vr/vrpn/package.nix
index 79b9cc8fcbe6..7da7bf1334b7 100644
--- a/pkgs/by-name/vr/vrpn/package.nix
+++ b/pkgs/by-name/vr/vrpn/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vrpn";
-  version = "07.40";
+  version = "07.42";
 
   src = fetchFromGitHub {
     owner = "vrpn";
     repo = "vrpn";
     rev = "version_${finalAttrs.version}";
-    hash = "sha256-9b/cadxgpRInFk7coXjaXlSmVZaviwwuaWT5cAKCdgI=";
+    hash = "sha256-TPmgRWFVjzFPnIZd5s81X8ygmtF5njOHu7p2Q9fbxrI=";
   };
 
   nativeBuildInputs = [
