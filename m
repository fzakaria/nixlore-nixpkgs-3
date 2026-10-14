From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-meta-json-schema: 16.12.0 -> 17.3.4
Date: Wed, 14 Oct 2026 04:20:14 +0000
Message-ID: <573881.patch.a1cf036cd1cc@nixpkgs.nixlore.dev>
In-Reply-To: <573881@nixpkgs.nixlore.dev>
References: <573881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573881/commits/a1cf036cd1cc127751d45a0a3006cfde63f5c54d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-meta-json-schema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/source-meta-json-schema/package.nix b/pkgs/by-name/so/source-meta-json-schema/package.nix
index cb7148cfc2ca..e3d08dbe2fb6 100644
--- a/pkgs/by-name/so/source-meta-json-schema/package.nix
+++ b/pkgs/by-name/so/source-meta-json-schema/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "source-meta-json-schema";
-  version = "16.12.0";
+  version = "17.3.4";
 
   src = fetchFromGitHub {
     owner = "sourcemeta";
     repo = "jsonschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-79onN0W+QnoJW9aj8sS6kJUTliQuR/TK3DCnMBHcMsM=";
+    hash = "sha256-MxXsxAchC1SZIPDFcpIEZ6lI51hth6fbtLdoT6fgqmw=";
   };
 
   nativeBuildInputs = [
