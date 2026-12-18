From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sec: 2.9.4 -> 2.9.5
Date: Fri, 18 Dec 2026 14:32:29 +0000
Message-ID: <604230.patch.b59174a1ca1e@nixpkgs.nixlore.dev>
In-Reply-To: <604230@nixpkgs.nixlore.dev>
References: <604230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604230/commits/b59174a1ca1eb9bae730e1575002a820bf8a681e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sec/package.nix b/pkgs/by-name/se/sec/package.nix
index b36116f82f89..5a9671cab6d0 100644
--- a/pkgs/by-name/se/sec/package.nix
+++ b/pkgs/by-name/se/sec/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sec";
-  version = "2.9.4";
+  version = "2.9.5";
 
   src = fetchFromGitHub {
     owner = "simple-evcorr";
     repo = "sec";
     rev = finalAttrs.version;
-    sha256 = "sha256-XF4Wc1uRz1PrIwDGh9AUsR4s5nij1G+DgZUY8ey2ZJA=";
+    sha256 = "sha256-16H8J1psiZLn7tLpyr/w/xS7FgoLNV+FqF8Dcyy/P2w=";
   };
 
   buildInputs = [ perl ];
