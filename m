From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-ca: 0.30.2 -> 0.31.0
Date: Wed, 16 Dec 2026 06:19:40 +0000
Message-ID: <603075.patch.76bf43d55493@nixpkgs.nixlore.dev>
In-Reply-To: <603075@nixpkgs.nixlore.dev>
References: <603075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603075/commits/76bf43d5549354cf6c1a6984ec49c3bf18b51244
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-ca/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/step-ca/package.nix b/pkgs/by-name/st/step-ca/package.nix
index 791ae675f1b6..e21808dadeb8 100644
--- a/pkgs/by-name/st/step-ca/package.nix
+++ b/pkgs/by-name/st/step-ca/package.nix
@@ -14,7 +14,7 @@
 
 buildGoModule rec {
   pname = "step-ca";
-  version = "0.30.2";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "smallstep";
@@ -25,10 +25,10 @@ buildGoModule rec {
     # Use forceFetchGit to fetch the source as git repo, as fetchGit isn't effected,
     # see https://github.com/NixOS/nixpkgs/issues/84312#issuecomment-2475948960.
     forceFetchGit = true;
-    hash = "sha256-4cvrjAVvMDHlNhY/lbfgl6ZvX5LJGnPx0Km2BjPX8iU=";
+    hash = "sha256-fDAzyIxW3wGrcgBMCropOf4s3akhrrYNec3RPO53bJo=";
   };
 
-  vendorHash = "sha256-FBkQXKNtstQ+F7jvKUj6oCbsri+SjGKy0tG59TtUHPQ=";
+  vendorHash = "sha256-0MELdqYUIo7jhwausqP+54Lkh9nzCjzFFXRn8U0bENg=";
 
   ldflags = [
     "-w"
