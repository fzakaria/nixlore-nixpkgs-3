From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxmaxima: 26.12.1 -> 26.12.2
Date: Mon, 28 Dec 2026 18:35:24 +0000
Message-ID: <608604.patch.ec1768dc60c8@nixpkgs.nixlore.dev>
In-Reply-To: <608604@nixpkgs.nixlore.dev>
References: <608604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608604/commits/ec1768dc60c8af4375f8f96e4b83c6eacb065aa7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxmaxima/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wx/wxmaxima/package.nix b/pkgs/by-name/wx/wxmaxima/package.nix
index d4f85c7911a2..2fedc5293392 100644
--- a/pkgs/by-name/wx/wxmaxima/package.nix
+++ b/pkgs/by-name/wx/wxmaxima/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxmaxima";
-  version = "26.12.1";
+  version = "26.12.2";
 
   src = fetchFromGitHub {
     owner = "wxMaxima-developers";
     repo = "wxmaxima";
     rev = "Version-${finalAttrs.version}";
-    hash = "sha256-0XHCUWehAOeh9GKGKJXTzBb2mmZQuJurZMtimsnRSG0=";
+    hash = "sha256-FJ5wQxWRXYFw1a0m3JmWQMKa/XqkPIj3mJ3vkw8tXsY=";
   };
 
   buildInputs = [
