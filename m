From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geonkick: 3.9.1 -> 3.9.2
Date: Thu, 17 Dec 2026 12:08:38 +0000
Message-ID: <603657.patch.c8b52b4b6d4d@nixpkgs.nixlore.dev>
In-Reply-To: <603657@nixpkgs.nixlore.dev>
References: <603657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603657/commits/c8b52b4b6d4d5bf2f4901c42e5dd7eb98a61e7ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geonkick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geonkick/package.nix b/pkgs/by-name/ge/geonkick/package.nix
index 0eddaf4e70d9..4679d52aec08 100644
--- a/pkgs/by-name/ge/geonkick/package.nix
+++ b/pkgs/by-name/ge/geonkick/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geonkick";
-  version = "3.9.1";
+  version = "3.9.2";
 
   src = fetchFromGitLab {
     owner = "Geonkick-Synthesizer";
     repo = "geonkick";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hvkj2fUNqn2ZR0rt19pvd5H/HHh+9ZNfvbhjxGR1WNM=";
+    hash = "sha256-eNxzistWfjtUXRaLzZBsO8gvXLjUplMwQuT4t/ofylc=";
   };
 
   nativeBuildInputs = [
