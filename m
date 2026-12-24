From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] lorem: 1.6 -> 1.7
Date: Thu, 24 Dec 2026 09:41:27 +0000
Message-ID: <606832.patch.d641ec117a47@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/d641ec117a477bc0d37175304c0b85d434a799d6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094127.D5fI0wMFuEiVw_JSqLT9LSs9Nc6aHctI36Yr3vUs3-Q@z>

diff: https://gitlab.gnome.org/World/design/lorem/-/compare/1.6...1.7
(cherry picked from commit 1585c707e774a1e56f7f037dabdcabb1d14c026f)
---
 pkgs/by-name/lo/lorem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lorem/package.nix b/pkgs/by-name/lo/lorem/package.nix
index 1cafda2338df..5eb8c9541250 100644
--- a/pkgs/by-name/lo/lorem/package.nix
+++ b/pkgs/by-name/lo/lorem/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lorem";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -26,12 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "design";
     repo = "lorem";
     rev = finalAttrs.version;
-    hash = "sha256-DY2UVB6N3vQehDm1s3KIjodUfyWu3QBo6NxWlPswDN4=";
+    hash = "sha256-NHoK8XLnK6kZviDIJDe1lX+Pz5tu+u/hrGMx6uDmies=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-DE0jzI9Tmusm6VT19PsmJoTYHQ4fjrg3ik6tAWhMVSA=";
+    hash = "sha256-WuH9Bh/F0puqFMQj1Dmkq4IEZ/XFIFOGWnHt0d0syCo=";
   };
 
   nativeBuildInputs = [
