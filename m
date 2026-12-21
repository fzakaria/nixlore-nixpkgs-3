From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2026-11-28 -> 0-unstable-2026-12-14
Date: Mon, 21 Dec 2026 17:28:01 +0000
Message-ID: <605622.patch.180b5bd4787a@nixpkgs.nixlore.dev>
In-Reply-To: <605622@nixpkgs.nixlore.dev>
References: <605622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605622/commits/180b5bd4787a44f4a9ecc4bf1e3a57b31b79a097
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vice.nix b/pkgs/by-name/li/libretroPackages/cores/vice.nix
index e0d833434611..385be298f0be 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vice.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2026-11-28";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "9dba3735d988a857a596cabcc0281ad20bcc90e4";
-    hash = "sha256-1VHDhLErBtWrJ7epCw9ZjKQLSr/AWExGV5NVn7zelAU=";
+    rev = "cd72607de795d70fee50b77b8ada053c7847ef55";
+    hash = "sha256-YovmRMJNLWJUX/v7ZSAlBCO0R40Wolqzp9ITDfCfcJ8=";
   };
 
   makefile = "Makefile";
