From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubedb-cli: 0.66.0 -> 0.70.0
Date: Sun, 11 Oct 2026 17:14:25 +0000
Message-ID: <572892.patch.ab2729ebf9d7@nixpkgs.nixlore.dev>
In-Reply-To: <572892@nixpkgs.nixlore.dev>
References: <572892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572892/commits/ab2729ebf9d779a09482aff35335bbaeb7bbd9b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubedb-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubedb-cli/package.nix b/pkgs/by-name/ku/kubedb-cli/package.nix
index 952ec48f9f23..41610c87e991 100644
--- a/pkgs/by-name/ku/kubedb-cli/package.nix
+++ b/pkgs/by-name/ku/kubedb-cli/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "kubedb-cli";
-  version = "0.66.0";
+  version = "0.70.0";
 
   src = fetchFromGitHub {
     owner = "kubedb";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-2JS+wvS+EBNrH+VGmfRp39sZjSBkTLX2iLuZuUQ3MZw=";
+    hash = "sha256-QKOtbzJKZcULVWm1F4m4XXfj7xW3d2xkud84xzDUQrA=";
   };
 
   vendorHash = null;
