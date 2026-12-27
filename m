From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zaparoo: 2.25.0 -> 2.26.0
Date: Sun, 27 Dec 2026 19:05:16 +0000
Message-ID: <608175.patch.f4242f6ad32f@nixpkgs.nixlore.dev>
In-Reply-To: <608175@nixpkgs.nixlore.dev>
References: <608175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608175/commits/f4242f6ad32ff73a800d083ee7c09f8cc1b2448f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227190516.KkWzwocWtihHsUr8mcS-ZJlnU_E7d_DB_VtxJPAQnec@z>

---
 pkgs/by-name/za/zaparoo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zaparoo/package.nix b/pkgs/by-name/za/zaparoo/package.nix
index 67efef142a8d..81dcf9c15cc7 100644
--- a/pkgs/by-name/za/zaparoo/package.nix
+++ b/pkgs/by-name/za/zaparoo/package.nix
@@ -18,19 +18,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "zaparoo";
-  version = "2.25.0";
+  version = "2.26.0";
 
   src = fetchFromGitHub {
     owner = "ZaparooProject";
     repo = "zaparoo-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0r0ytSb4gFE1jM4ENB875srYUZ+yCKPrrtvK16aZiG0=";
+    hash = "sha256-/7Z/TwzFDGlvZX2zySzh5Cs/LGWQz/DQBcvU9DGR+yQ=";
   };
 
   patches = [
   ];
 
-  vendorHash = "sha256-uIjj/SSRc/ZavxA96RCpidNfgPRURg8JasMKj1FqoEo=";
+  vendorHash = "sha256-K6YAKcKMSbGPwElHIPkarmZqjvvPFpmqi1z7BgwCg3I=";
 
   webUIVersion = "2.0.3";
   webUI = fetchurl {
