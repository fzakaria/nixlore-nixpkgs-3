From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ethercat: 1.6.13 -> 1.7.0
Date: Thu, 24 Dec 2026 10:09:31 +0000
Message-ID: <606836.patch.3256e100beb7@nixpkgs.nixlore.dev>
In-Reply-To: <606836@nixpkgs.nixlore.dev>
References: <606836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606836/commits/3256e100beb7573b0b1f1c10f4427dbf426dc961
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 6823f9aa4939..975c1f3ccf1d 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ethercat";
-  version = "1.6.13";
+  version = "1.7.0";
 
   src = fetchFromGitLab {
     owner = "etherlab.org";
     repo = "ethercat";
     tag = finalAttrs.version;
-    hash = "sha256-84CCN8FMaqhQM4ysLXvUlYIu7NLsIjeoj7qrVweODUI=";
+    hash = "sha256-2dcEvg6S5dOjuJm2XekooQ1RApKSK43WYtFRw3L8Eko=";
   };
 
   separateDebugInfo = true;
