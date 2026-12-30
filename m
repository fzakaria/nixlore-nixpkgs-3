From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remind: 06.03.09 -> 06.03.10
Date: Wed, 30 Dec 2026 23:00:15 +0000
Message-ID: <609601.patch.5084daffde6a@nixpkgs.nixlore.dev>
In-Reply-To: <609601@nixpkgs.nixlore.dev>
References: <609601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609601/commits/5084daffde6a73cb315259735fe8ed663dbd5edc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index aeb4a7e38e18..3e4e7e3188fe 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -16,11 +16,11 @@
 
 tcl.mkTclDerivation (finalAttrs: {
   pname = "remind";
-  version = "06.03.09";
+  version = "06.03.10";
 
   src = fetchzip {
     url = "https://dianne.skoll.ca/projects/remind/download/remind-${finalAttrs.version}.tar.gz";
-    hash = "sha256-p/WyFjY1iv6aC3Az5CINBes/F7dwYRfVINqsWF2ktyE=";
+    hash = "sha256-8z0PTkpysN/N6pqu88kyT0V7++0kagm2ZmIhTUnDHz0=";
   };
 
   buildInputs = [
