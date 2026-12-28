From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.universal-remote-card: 4.12.6 -> 4.12.7
Date: Mon, 28 Dec 2026 07:38:52 +0000
Message-ID: <608375.patch.5122d45e3086@nixpkgs.nixlore.dev>
In-Reply-To: <608375@nixpkgs.nixlore.dev>
References: <608375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608375/commits/5122d45e30867be8c89a1ea38d498ebb6c098756
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../universal-remote-card/package.nix                       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
index 5ac7e6bd55b3..21e76a2bb90a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "universal-remote-card";
-  version = "4.12.6";
+  version = "4.12.7";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "android-tv-card";
     rev = version;
-    hash = "sha256-gWI3QU+RMdrUiMqUIRtbrV4wJxxGNdSfWrCzm13ZUug=";
+    hash = "sha256-179gMI3OfCDqZmTg+sefFAbmsc8Fev3TiG8zWuGsKYs=";
   };
 
-  npmDepsHash = "sha256-Vfn5H34YImpEhzUcmjlunfa65i9xkwBOZLrCWIPAl9g=";
+  npmDepsHash = "sha256-Uo6r3Q4Iw1CMK2tY8N89L2UCF2ungxlQHr7IvDRG8cs=";
 
   installPhase = ''
     runHook preInstall
