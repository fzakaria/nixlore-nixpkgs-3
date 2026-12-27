From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonotype: 1.6.0 -> 1.7.0
Date: Sun, 27 Dec 2026 19:49:32 +0000
Message-ID: <608191.patch.bbb469d74b47@nixpkgs.nixlore.dev>
In-Reply-To: <608191@nixpkgs.nixlore.dev>
References: <608191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608191/commits/bbb469d74b47a490add6b031f44525d0e6f33b92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonotype/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonotype/package.nix b/pkgs/by-name/mo/moonotype/package.nix
index 9eca069beb5b..be15e8313ba6 100644
--- a/pkgs/by-name/mo/moonotype/package.nix
+++ b/pkgs/by-name/mo/moonotype/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "moonotype";
-  version = "1.6.0";
+  version = "1.7.0";
   __structuredAttrs = true;
 
   outputs = [
@@ -20,7 +20,7 @@ buildNpmPackage (finalAttrs: {
     owner = "Cherry";
     repo = "moonotype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8qKhACEND1Z7RawVP4UYfpCZUol8BU9m6LE12N1X73I=";
+    hash = "sha256-ZfWPxGN2GHhEcWcU8NGkZQHZ1wApRl6q7T0UpVXg1LA=";
   };
 
   npmDepsHash = "sha256-Kf1ZQYLr294+FvOEzx+uRvdUqguW2/tLjMvVXT74yFA=";
