From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dblab: 0.55.3 -> 0.57.0
Date: Wed, 30 Dec 2026 06:47:36 +0000
Message-ID: <609321.patch.eb8409dfaa78@nixpkgs.nixlore.dev>
In-Reply-To: <609321@nixpkgs.nixlore.dev>
References: <609321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609321/commits/eb8409dfaa78083ab969cd3bb5f336d52ba6251b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dblab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/db/dblab/package.nix b/pkgs/by-name/db/dblab/package.nix
index 601dd474b524..fdc45fefc0d0 100644
--- a/pkgs/by-name/db/dblab/package.nix
+++ b/pkgs/by-name/db/dblab/package.nix
@@ -9,16 +9,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "dblab";
-  version = "0.55.3";
+  version = "0.57.0";
 
   src = fetchFromGitHub {
     owner = "danvergara";
     repo = "dblab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V4xcwqw5bYnDC52rFWnfmmUXA2LjS7P0uhVOxBRsOYY=";
+    hash = "sha256-qKtjfNWMsW+D1nR59FYITX/GU9Dlc740GzdOgjgtqQw=";
   };
 
-  vendorHash = "sha256-7hVOl14LB2kZYoog82ZpKrd3/3fW0rzdtr53NlwnTjQ=";
+  vendorHash = "sha256-KeI4361M/4dGmPTSNZZiwjgvpfSWV5WN44G0oUVzevQ=";
   # Fix case-insensitive conflicts producing platform-dependent checksums
   # https://github.com/microsoft/go-mssqldb/issues/234
   proxyVendor = true;
