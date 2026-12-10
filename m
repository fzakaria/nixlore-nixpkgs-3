From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziggity: 0.70.0 -> 0.76.0
Date: Thu, 10 Dec 2026 21:39:00 +0000
Message-ID: <600510.patch.6d489aac32ab@nixpkgs.nixlore.dev>
In-Reply-To: <600510@nixpkgs.nixlore.dev>
References: <600510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600510/commits/6d489aac32ab4280bf1f9dcf56d391798aa2e941
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/ziggity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziggity/package.nix b/pkgs/by-name/zi/ziggity/package.nix
index cee43eebe9b3..25e840b2fb73 100644
--- a/pkgs/by-name/zi/ziggity/package.nix
+++ b/pkgs/by-name/zi/ziggity/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziggity";
-  version = "0.70.0";
+  version = "0.76.0";
 
   src = fetchFromGitHub {
     owner = "simoarpe";
     repo = "ziggity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jiz9VfY/Zaa8P4vuK525AQNkh2rxmkNuN19ISEVfaWM=";
+    hash = "sha256-qpEE9QSk25CtwMqHm0nJRxEkY/om2Bc1IGeYlaFIuOg=";
   };
 
   zigDeps = zig.fetchDeps {
