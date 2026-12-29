From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miracle-wm: 0.12.0 -> 0.13.1
Date: Tue, 29 Dec 2026 18:41:55 +0000
Message-ID: <609056.patch.c0537fe54156@nixpkgs.nixlore.dev>
In-Reply-To: <609056@nixpkgs.nixlore.dev>
References: <609056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609056/commits/c0537fe54156783d97a2acd7260f6a87603c475c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miracle-wm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index 8178abf443a6..f64faab37a09 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miracle-wm";
-  version = "0.12.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "miracle-wm-org";
     repo = "miracle-wm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e6JP1LeROwFi5h0gJaDQ7b5baC+CJ9bmZ81pND7+WB8=";
+    hash = "sha256-0LkI6FJOA9D8wApLP09bO2HVxHbaX1HDGvTBvvH1H7U=";
   };
 
   postPatch = ''
