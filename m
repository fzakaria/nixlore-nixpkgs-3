From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmod: 34.2 -> 34.4
Date: Mon, 28 Dec 2026 03:52:08 +0000
Message-ID: <608336.patch.eb70795c13ae@nixpkgs.nixlore.dev>
In-Reply-To: <608336@nixpkgs.nixlore.dev>
References: <608336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608336/commits/eb70795c13ae2a2094e678069b61d5a0c21f4fce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
index 8cbf1f9ded68..27e08cc57d05 100644
--- a/pkgs/os-specific/linux/kmod/default.nix
+++ b/pkgs/os-specific/linux/kmod/default.nix
@@ -27,11 +27,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmod";
-  version = "34.2";
+  version = "34.4";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/utils/kernel/kmod/kmod.git/snapshot/kmod-${finalAttrs.version}.tar.gz";
-    hash = "sha256-+fSM9ver+Yg9YbKuqiheKbqkLaZBPRuu0dey6gXQHyE=";
+    hash = "sha256-9tHQMXFDDQJDbi9T6x1VaOZqVdeTNxMs3bHQdkFWjfc=";
   };
 
   outputs = [
