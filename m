From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geonkick: 3.9.2 -> 3.9.3
Date: Tue, 29 Dec 2026 19:23:24 +0000
Message-ID: <609074.patch.47213f497b5f@nixpkgs.nixlore.dev>
In-Reply-To: <609074@nixpkgs.nixlore.dev>
References: <609074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609074/commits/47213f497b5f355f550c9a029fb5864c790f7150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geonkick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geonkick/package.nix b/pkgs/by-name/ge/geonkick/package.nix
index 4679d52aec08..d47e6b38ced8 100644
--- a/pkgs/by-name/ge/geonkick/package.nix
+++ b/pkgs/by-name/ge/geonkick/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geonkick";
-  version = "3.9.2";
+  version = "3.9.3";
 
   src = fetchFromGitLab {
     owner = "Geonkick-Synthesizer";
     repo = "geonkick";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eNxzistWfjtUXRaLzZBsO8gvXLjUplMwQuT4t/ofylc=";
+    hash = "sha256-mnAPBVMSnct1pRUB7FYOSythGxbFo0r1KXpkFpcwHhs=";
   };
 
   nativeBuildInputs = [
