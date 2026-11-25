From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z13ctl: 1.4.2 -> 1.4.5
Date: Wed, 25 Nov 2026 19:09:58 +0000
Message-ID: <593235.patch.876e30f91373@nixpkgs.nixlore.dev>
In-Reply-To: <593235@nixpkgs.nixlore.dev>
References: <593235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593235/commits/876e30f913733125964b328686e686cdc4485d74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z1/z13ctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
index 20dc6ce6473e..7e8d949783a8 100644
--- a/pkgs/by-name/z1/z13ctl/package.nix
+++ b/pkgs/by-name/z1/z13ctl/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "z13ctl";
-  version = "1.4.2";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "dahui";
     repo = "z13ctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VXZJe7CydX5dIggAF2QAL0SVnoJ4xnD6BeAfi8gTLnU=";
+    hash = "sha256-NUydMxuJTqAeEGxLqaQ1Y2m9kR2+gbGyOzg8zNppGcg=";
   };
 
   # Upstream bumped github.com/dahui/z13ctl/api to v1.3.0 in go.mod without updating go.sum
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     EOF
   '';
 
-  vendorHash = "sha256-Fik/Tks4fWNA9uhRj7WTYXQlLcluPXrJq1OATTjhMuo=";
+  vendorHash = "sha256-MmTbodDm6g8HFWOF4ziOUJkk7T0WIy3ZldYQFMX+ID0=";
 
   subPackages = [ "." ];
 
