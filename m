From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpunit: 13.5.1 -> 13.5.2
Date: Tue, 15 Dec 2026 13:33:07 +0000
Message-ID: <602773.patch.1f48349d5df6@nixpkgs.nixlore.dev>
In-Reply-To: <602773@nixpkgs.nixlore.dev>
References: <602773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602773/commits/1f48349d5df624940b6f09557f11e0eeabde814a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215133307.qsSo9KvT9DStGR7C6jH2IUwVNHZOnml-FPtoEnp-2_4@z>

---
 pkgs/by-name/ph/phpunit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
index b1af935c0d1e..5601f89208ee 100644
--- a/pkgs/by-name/ph/phpunit/package.nix
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpunit";
-  version = "13.5.1";
+  version = "13.5.2";
 
   src = fetchFromGitHub {
     owner = "sebastianbergmann";
     repo = "phpunit";
     tag = finalAttrs.version;
-    hash = "sha256-Ehm8dl76b74kycG2CqhknNpfuv0jvcQs0Nca3B3ehzc=";
+    hash = "sha256-0xQXW2RohdFMniwx3ewcQ5Tm/vlvOWB+9HsrE4buo4Q=";
   };
 
-  vendorHash = "sha256-QBFP8yYCyDM6fLo1q3/y7+IOy/tYIKSVVF+veOzsQhE=";
+  vendorHash = "sha256-KmOGmtKyjK0CWUV4dDAMqxlcu2KMY0UGmrMtw1Skhj8=";
 
   passthru = {
     updateScript = nix-update-script { };
