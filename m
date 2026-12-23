From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ip2location-c: 8.7.0 -> 8.7.1
Date: Wed, 23 Dec 2026 01:59:29 +0000
Message-ID: <606241.patch.eacd03a6bb6b@nixpkgs.nixlore.dev>
In-Reply-To: <606241@nixpkgs.nixlore.dev>
References: <606241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606241/commits/eacd03a6bb6b60ca3850fc7c11cf92c14acd5013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ip2location-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ip2location-c/package.nix b/pkgs/by-name/ip/ip2location-c/package.nix
index 34c67fd3d49a..8f83714cc387 100644
--- a/pkgs/by-name/ip/ip2location-c/package.nix
+++ b/pkgs/by-name/ip/ip2location-c/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ip2location-c";
-  version = "8.7.0";
+  version = "8.7.1";
 
   src = fetchFromGitHub {
     owner = "ip2location";
     repo = "IP2Location-C-Library";
     rev = finalAttrs.version;
-    sha256 = "sha256-kp0tNZPP9u2xxFOmBAdivsVLtyF66o38H6eRrs2/S/Y=";
+    sha256 = "sha256-/YOyHMD2S2NYt2gpc4AxDu43wMsSO590RxlN7HoQfcs=";
   };
 
   nativeBuildInputs = [
