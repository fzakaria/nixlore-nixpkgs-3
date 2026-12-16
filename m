From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xiphos: 4.5.0 -> 4.5.1
Date: Wed, 16 Dec 2026 04:09:15 +0000
Message-ID: <603049.patch.99866c859931@nixpkgs.nixlore.dev>
In-Reply-To: <603049@nixpkgs.nixlore.dev>
References: <603049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603049/commits/99866c859931b91a7df8faf291416d9db1c3ffce
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xiphos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xi/xiphos/package.nix b/pkgs/by-name/xi/xiphos/package.nix
index 3fce1508c260..7a602b66b3de 100644
--- a/pkgs/by-name/xi/xiphos/package.nix
+++ b/pkgs/by-name/xi/xiphos/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xiphos";
-  version = "4.5.0";
+  version = "4.5.1";
 
   src = fetchFromGitHub {
     owner = "crosswire";
     repo = "xiphos";
     tag = finalAttrs.version;
-    hash = "sha256-yZEdyjFcWchUOXqU94BC6KAcZRbVUkOEqe2umCnuq2E=";
+    hash = "sha256-1k9h2QfptMdGzUmh2EkBaEVlP0/1+UJdSKy/AliQ8Tg=";
   };
 
   nativeBuildInputs = [
