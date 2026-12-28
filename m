From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stretchly: 1.22.1 -> 1.23.0
Date: Mon, 28 Dec 2026 09:49:37 +0000
Message-ID: <608400.patch.a2fd679f2b72@nixpkgs.nixlore.dev>
In-Reply-To: <608400@nixpkgs.nixlore.dev>
References: <608400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608400/commits/a2fd679f2b72256e8b6c0f750935395fddca77e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stretchly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stretchly/package.nix b/pkgs/by-name/st/stretchly/package.nix
index 66d074ca8824..da7efd2f5e23 100644
--- a/pkgs/by-name/st/stretchly/package.nix
+++ b/pkgs/by-name/st/stretchly/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stretchly";
-  version = "1.22.1";
+  version = "1.23.0";
 
   src =
     let
@@ -27,8 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/hovancik/stretchly/releases/download/v${finalAttrs.version}/stretchly-${finalAttrs.version}${suffix}.tar.xz";
       hash = selectSystem {
-        x86_64-linux = "sha256-Q5Z6os50E5D5aqBK/k5GBlgo3i1HmpOl3atrhvvPGnI=";
-        aarch64-linux = "sha256-B3jqQbrjPwZlfIH2Jd8H0tRMT0TDYlfNL6n+ETBDsmg=";
+        x86_64-linux = "sha256-4iRrTC9uVT2Y4qRdukw7OgL5F78SDiIRziSKIl2gOhw=";
+        aarch64-linux = "sha256-UgGvMnJoM93MftYJLrl8iDsVFfQuq+YLmUQx8tyiYao=";
       };
     };
 
