From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.apexcharts-card: 2.2.4 -> 3.2.0
Date: Fri, 04 Dec 2026 20:37:50 +0000
Message-ID: <597644.patch.894dc1c7f2ff@nixpkgs.nixlore.dev>
In-Reply-To: <597644@nixpkgs.nixlore.dev>
References: <597644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597644/commits/894dc1c7f2ffe0a81aee46931a5a32ce40429a48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/apexcharts-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
index 5ae69f19dbf1..bc0e808abafc 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "apexcharts-card";
-  version = "2.2.4";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "RomRider";
     repo = "apexcharts-card";
     rev = "v${version}";
-    hash = "sha256-wsd8609e/T3Q7NgpgJSQCth8wsObxvtimUvVe8giBxs=";
+    hash = "sha256-VyH1JBL8zlfR1HaoW0//KyhN9yozBpjd1WjR/TdKU8A=";
   };
 
-  npmDepsHash = "sha256-mdVLudInGfHXvz6NVzifGAOOA3wpOB4Czbjxsa+sEyQ=";
+  npmDepsHash = "sha256-OXs+DNszZB0beeMU0oS5hT8V5Z3VndKC0sl2dpwziFw=";
 
   installPhase = ''
     runHook preInstall
