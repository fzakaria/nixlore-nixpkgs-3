From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.20.6 -> 2.20.7
Date: Thu, 24 Dec 2026 19:06:39 +0000
Message-ID: <606998.patch.edf18b4da469@nixpkgs.nixlore.dev>
In-Reply-To: <606998@nixpkgs.nixlore.dev>
References: <606998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606998/commits/edf18b4da469ef31ae15c12f0ab73f2cec67464c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index acd4492abb02..6ef200cdb9ff 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -11,7 +11,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "goreleaser";
-  version = "2.20.6";
+  version = "2.20.7";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGo127Module (finalAttrs: {
     owner = "goreleaser";
     repo = "goreleaser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lSLSQ9VRhpldDoY5h6AuIjvlyv/xPF7JVrV+8bZT1j8=";
+    hash = "sha256-3TVXhlR0TOHo1KjT4Z+ZgWdE8ozufK0JHLY3I7Kjz9Y=";
   };
 
-  vendorHash = "sha256-DrFVqBhPTJd49r+WzTr4L0LrJk2klzz/1s7dfQhoeF8=";
+  vendorHash = "sha256-0Acpqiuf2ZoylpZrcv1qglyGfXX1HYBOnjv7wF89i8w=";
 
   ldflags = [
     "-s"
