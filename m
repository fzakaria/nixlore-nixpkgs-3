From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] libretro.beetle-saturn: 0-unstable-2026-12-08 -> 0-unstable-2026-12-17
Date: Mon, 21 Dec 2026 21:35:03 +0000
Message-ID: <605724.patch.3933ed36d3c6@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/3933ed36d3c6945ee2107f617606cfa0d9439d08
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
index 2a535c5be21a..eddfe53324b4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-saturn";
-  version = "0-unstable-2026-12-08";
+  version = "0-unstable-2026-12-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-saturn-libretro";
-    rev = "673f3e5bd5f410bb8a824f27fb591c904e365fcf";
-    hash = "sha256-bgEnDoYzVFMitmLvp1E6WVLgF3TTg7gdu1z42xw00oE=";
+    rev = "0094b49fc0c01acb6d6636506559ed6c7378ae1f";
+    hash = "sha256-6T6uuKlvgrT+dVJdt+h5UP9h/7GjO6Cls7GUowkzsmk=";
   };
 
   makefile = "Makefile";
