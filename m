From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] heaptrack: 1.5.0-unstable-2025-07-21 -> 1.5.0-unstable-2026-12-19
Date: Thu, 24 Dec 2026 03:11:26 +0000
Message-ID: <606759.patch.50d9c1b402be@nixpkgs.nixlore.dev>
In-Reply-To: <606759@nixpkgs.nixlore.dev>
References: <606759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606759/commits/50d9c1b402be333f05335357317685ea90ef9da8
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heaptrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index 93a8f5b2dc90..aa5d65f95431 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "heaptrack";
-  version = "1.5.0-unstable-2025-07-21";
+  version = "1.5.0-unstable-2026-12-19";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "sdk";
     repo = "heaptrack";
-    rev = "9db5d53df554959478575e080648f6854d362faf";
-    hash = "sha256-8NLpp/+PK3wIB5Sx0Z1185DCDQ18zsGj9Wp5YNKgX8E=";
+    rev = "a872f4c42f5491bdb80f1dce6b32d82f61825e6f";
+    hash = "sha256-+IrADFC9915d4T5jfChENDnII+5ziiFVVjPvrxM7u38=";
   };
 
   patches = [
