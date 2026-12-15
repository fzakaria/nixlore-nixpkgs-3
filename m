From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] context7-mcp: 4.9.4 -> 4.9.9
Date: Tue, 15 Dec 2026 16:11:04 +0000
Message-ID: <602831.patch.0261719c980c@nixpkgs.nixlore.dev>
In-Reply-To: <602831@nixpkgs.nixlore.dev>
References: <602831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602831/commits/0261719c980c3214b5e8202a67a1403ad2b58fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/context7-mcp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/context7-mcp/package.nix b/pkgs/by-name/co/context7-mcp/package.nix
index cfae62d935d8..6a09170ed5bb 100644
--- a/pkgs/by-name/co/context7-mcp/package.nix
+++ b/pkgs/by-name/co/context7-mcp/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "context7-mcp";
-  version = "4.9.4";
+  version = "4.9.9";
 
   src = fetchFromGitHub {
     owner = "upstash";
     repo = "context7";
     tag = "${tag-prefix}@${finalAttrs.version}";
-    hash = "sha256-BcvqfFlmJNMAmQkUCq07+S0yYjVxYi0TdgzkpgtkKnk=";
+    hash = "sha256-q1u31jhJ5wB5+QVImSKolzaA4XWBmA0VF/uaNLKTCGs=";
   };
 
   nativeBuildInputs = [
