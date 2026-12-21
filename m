From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/49] ansifilter: 2.24 -> 2.25
Date: Mon, 21 Dec 2026 09:32:27 +0000
Message-ID: <605404.patch.7def32152b86@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/7def32152b868448fa1527095b205ee0b3839c99
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansifilter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index cf6325e08216..412a76164c64 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ansifilter";
-  version = "2.24";
+  version = "2.25";
 
   src = fetchFromGitLab {
     owner = "saalen";
     repo = "ansifilter";
     tag = finalAttrs.version;
-    hash = "sha256-0ghiBiZ9gPFwQS3rMmAy6PCopZUdsVMVQsFRs0ehMaU=";
+    hash = "sha256-jyS8HHO0SMQD0V+hFfMZ21u+UqCewmZR8u7eqUSvhjA=";
   };
 
   nativeBuildInputs = [
