From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: 4.4.3 -> 4.4.5
Date: Thu, 17 Dec 2026 15:03:00 +0000
Message-ID: <603807.patch.7237649cec8b@nixpkgs.nixlore.dev>
In-Reply-To: <603807@nixpkgs.nixlore.dev>
References: <603807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603807/commits/7237649cec8be2270704436f35b51c459435e86b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 1d1ffc67e84f..7849423c8c8b 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kew";
-  version = "4.4.3";
+  version = "4.4.5";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "kew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7lVbgr5nN2TcrB6Sj1swj1fdKwB2g5TXOBNDb+pcisw=";
+    hash = "sha256-wLZb1/oASfdtamFhUqs9WgmLTStGdpXuGLw0f1TCkAA=";
   };
 
   postPatch = ''
