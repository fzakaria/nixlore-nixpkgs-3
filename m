From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/80] wxmaxima: 26.12.0 -> 26.12.1
Date: Wed, 16 Dec 2026 21:30:19 +0000
Message-ID: <603416.patch.bf09b5ed9892@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/bf09b5ed9892a835e4e504d0145a0aa386c8ec91
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxmaxima/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wx/wxmaxima/package.nix b/pkgs/by-name/wx/wxmaxima/package.nix
index 78e95d6aabf8..d4f85c7911a2 100644
--- a/pkgs/by-name/wx/wxmaxima/package.nix
+++ b/pkgs/by-name/wx/wxmaxima/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxmaxima";
-  version = "26.12.0";
+  version = "26.12.1";
 
   src = fetchFromGitHub {
     owner = "wxMaxima-developers";
     repo = "wxmaxima";
     rev = "Version-${finalAttrs.version}";
-    hash = "sha256-jO4ibjcYOT4D1NigZ0PJiEpkxeevXUrczdo8vxT+Jl4=";
+    hash = "sha256-0XHCUWehAOeh9GKGKJXTzBb2mmZQuJurZMtimsnRSG0=";
   };
 
   buildInputs = [
