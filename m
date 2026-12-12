From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] zaparoo: 2.24.0 -> 2.25.0
Date: Sat, 12 Dec 2026 15:20:52 +0000
Message-ID: <601400.patch.43eafb632a9e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/43eafb632a9e7cf7e3ae7f8c9e98bd4de7adf867
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zaparoo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zaparoo/package.nix b/pkgs/by-name/za/zaparoo/package.nix
index 3e6e10d2cc43..67efef142a8d 100644
--- a/pkgs/by-name/za/zaparoo/package.nix
+++ b/pkgs/by-name/za/zaparoo/package.nix
@@ -18,19 +18,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "zaparoo";
-  version = "2.24.0";
+  version = "2.25.0";
 
   src = fetchFromGitHub {
     owner = "ZaparooProject";
     repo = "zaparoo-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tLrvxSWRQkesJQgKgYAr6iw4B7JXpFx0cUmz6+Abu+8=";
+    hash = "sha256-0r0ytSb4gFE1jM4ENB875srYUZ+yCKPrrtvK16aZiG0=";
   };
 
   patches = [
   ];
 
-  vendorHash = "sha256-3Z/W3J2NijDncR8ZA95eLu7z3UdNPrNFrW4UPgKlyMg=";
+  vendorHash = "sha256-uIjj/SSRc/ZavxA96RCpidNfgPRURg8JasMKj1FqoEo=";
 
   webUIVersion = "2.0.3";
   webUI = fetchurl {
