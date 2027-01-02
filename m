From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-saturn: 0-unstable-2026-12-17 -> 0-unstable-2027-01-02
Date: Sat, 02 Jan 2027 09:58:32 +0000
Message-ID: <610499.patch.910989b9ad92@nixpkgs.nixlore.dev>
In-Reply-To: <610499@nixpkgs.nixlore.dev>
References: <610499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610499/commits/910989b9ad92b33567ea2d15432f40af5314967a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
index 54fd32b4d0f0..12cbfe610f86 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-saturn";
-  version = "0-unstable-2026-12-17";
+  version = "0-unstable-2027-01-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-saturn-libretro";
-    rev = "0094b49fc0c01acb6d6636506559ed6c7378ae1f";
-    hash = "sha256-6T6uuKlvgrT+dVJdt+h5UP9h/7GjO6Cls7GUowkzsmk=";
+    rev = "7b355ed369bcf4a843c7a36937e16b727d8dd431";
+    hash = "sha256-CygF97/NGVeASRFX0N0pvlGcz4GanA5t+CZCDejwopg=";
   };
 
   makefile = "Makefile";
