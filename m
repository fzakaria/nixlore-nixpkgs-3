From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbouncer: 1.26.1 -> 1.26.2
Date: Wed, 16 Dec 2026 01:14:05 +0000
Message-ID: <603017.patch.1151349f1995@nixpkgs.nixlore.dev>
In-Reply-To: <603017@nixpkgs.nixlore.dev>
References: <603017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603017/commits/1151349f1995c95180a83fb297cef14b758473f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216011405.tkkPQiJie7q8NseqoPB-rHhX6UhYtqT3t-pUZzyMRUo@z>

---
 pkgs/by-name/pg/pgbouncer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgbouncer/package.nix b/pkgs/by-name/pg/pgbouncer/package.nix
index 0fc2f4ebefa1..0963c94b8312 100644
--- a/pkgs/by-name/pg/pgbouncer/package.nix
+++ b/pkgs/by-name/pg/pgbouncer/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgbouncer";
-  version = "1.26.1";
+  version = "1.26.2";
 
   src = fetchurl {
     url = "https://www.pgbouncer.org/downloads/files/${finalAttrs.version}/pgbouncer-${finalAttrs.version}.tar.gz";
-    hash = "sha256-AIhqKZS0hEzTcRCXDfd3dyz8QqdMQAUiyC+6UJo/Qtk=";
+    hash = "sha256-vDxyQRYM2hZI00qJvqMXsqC+XbCidrQjK0qIDWA5Vtc=";
   };
 
   nativeBuildInputs = [
