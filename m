From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rogcat: update hash
Date: Fri, 25 Dec 2026 16:22:21 +0000
Message-ID: <607282.patch.18d5d4356c5e@nixpkgs.nixlore.dev>
In-Reply-To: <607282@nixpkgs.nixlore.dev>
References: <607282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607282/commits/18d5d4356c5ec4944f09c40faf578d5dd2ebaca8
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogcat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rogcat/package.nix b/pkgs/by-name/ro/rogcat/package.nix
index 9bc75e46d7e5..a1ae8326acbc 100644
--- a/pkgs/by-name/ro/rogcat/package.nix
+++ b/pkgs/by-name/ro/rogcat/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "flxo";
     repo = "rogcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bQEpwDDzo1rQ5g99sWT9lHkFBfsrmlkIMtKMeL9sm70=";
+    hash = "sha256-N5MbHPOGR/BJYUfPufk4y0MEb6asMD/MdlXU436rrxA=";
   };
 
   cargoHash = "sha256-MO3YtcabrvHGrRUlR6Hr/yrcuxfhzimjm6hr3mPghUQ=";
