From: "Alessandro Chitarrini" <140112899+chitvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tellico: 4.2.2 -> 4.3.2
Date: Tue, 22 Dec 2026 16:03:18 +0000
Message-ID: <606015.patch.0731c0b1eaa9@nixpkgs.nixlore.dev>
In-Reply-To: <606015@nixpkgs.nixlore.dev>
References: <606015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606015/commits/0731c0b1eaa9582bdeaee1517492688467a6b7c3
X-GitHub-Login: chitvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tellico/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tellico/package.nix b/pkgs/by-name/te/tellico/package.nix
index 7f086a002c17..a8335549196b 100644
--- a/pkgs/by-name/te/tellico/package.nix
+++ b/pkgs/by-name/te/tellico/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tellico";
-  version = "4.2.2";
+  version = "4.3.2";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "office";
     repo = "tellico";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6V5eM6XU2P5GJRkW2oNtUcDZH+4Wlsz+bivrsqWOw4M=";
+    hash = "sha256-fbm4chKD9eWTTle8s2/4lJgh6Q5DZfiABNPuCkwkePs=";
   };
 
   nativeBuildInputs = [
