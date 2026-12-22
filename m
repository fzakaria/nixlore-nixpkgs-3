From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultimate-doom-builder: 4350 -> 4353
Date: Tue, 22 Dec 2026 10:57:22 +0000
Message-ID: <605946.patch.4c0607a9f11c@nixpkgs.nixlore.dev>
In-Reply-To: <605946@nixpkgs.nixlore.dev>
References: <605946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605946/commits/4c0607a9f11c8d71962efac929b3160cca4b46e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultimate-doom-builder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index 4fab1508be10..6ce309a6b2da 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ultimate-doom-builder";
-  version = "4350";
+  version = "4353";
 
   src = fetchFromGitHub {
     owner = "UltimateDoomBuilder";
     repo = "UltimateDoomBuilder";
     tag = "R${finalAttrs.version}";
-    hash = "sha256-tG2tg0j0J/lnX6CFTX27zuPf2HMCdXOqrhCzcTwznK0=";
+    hash = "sha256-e+6wDoj485ZMSXnK4rPa5WTcDLhQczej6XcCw92+bQI=";
     # The build embeds the commit count and short hash, which upstream reads from git
     deepClone = true;
     leaveDotGit = false;
