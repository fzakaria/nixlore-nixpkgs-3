From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppsspp: 2.0.1 -> 2.0.2
Date: Sat, 02 Jan 2027 03:37:10 +0000
Message-ID: <610414.patch.9d7f34317bae@nixpkgs.nixlore.dev>
In-Reply-To: <610414@nixpkgs.nixlore.dev>
References: <610414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610414/commits/9d7f34317baeabc28c94f0b791f72ca06c75ff8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index 82a99e426bbf..116b9322bb92 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -28,14 +28,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ppsspp";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-zX4kR2D/qOr5VlIUFkCU7YgpLBu4TOiSktLWB6YbApY=";
+    hash = "sha256-e0814yszZbAKc0nQAyvzpaPZQvnlwEAl34eI22NkR28=";
   };
 
   nativeBuildInputs = [
