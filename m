From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjwt: 1.18.1 -> 1.18.4
Date: Tue, 15 Dec 2026 15:11:37 +0000
Message-ID: <602806.patch.30c9b50f63bc@nixpkgs.nixlore.dev>
In-Reply-To: <602806@nixpkgs.nixlore.dev>
References: <602806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602806/commits/30c9b50f63bcc75c2eba1d8414ba6fa7154875b8
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjwt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libjwt/package.nix b/pkgs/by-name/li/libjwt/package.nix
index df33c4c12703..62f053ca3c93 100644
--- a/pkgs/by-name/li/libjwt/package.nix
+++ b/pkgs/by-name/li/libjwt/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjwt";
-  version = "1.18.1";
+  version = "1.18.4";
 
   src = fetchFromGitHub {
     owner = "benmcollins";
     repo = "libjwt";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0gFMeSW4gfbI6MUctcN8UuKhMDswaT8BzHTV2VuwZzc=";
+    sha256 = "sha256-Oy1mSJOQX4aVPp83ScbvB09N3C1ypzryZlPcn0rn2BU=";
   };
 
   buildInputs = [
