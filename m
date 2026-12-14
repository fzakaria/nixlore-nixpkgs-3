From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ssm-agent: 3.3.5828.0 -> 3.3.6133.0
Date: Mon, 14 Dec 2026 13:37:15 +0000
Message-ID: <602325.patch.d37ecad30ffb@nixpkgs.nixlore.dev>
In-Reply-To: <602325@nixpkgs.nixlore.dev>
References: <602325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602325/commits/d37ecad30ffb9d8eefd091c315e07ad44a452c54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 6099a8e5742e..e975be0fa74a 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -43,13 +43,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "amazon-ssm-agent";
-  version = "3.3.5828.0";
+  version = "3.3.6133.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-ssm-agent";
     tag = finalAttrs.version;
-    hash = "sha256-Hj6sDD+FXeJcQMRUtsueJfvso6hGX1vHq8rXi4nUReU=";
+    hash = "sha256-HY+Pe1JtW5kHQL7hY5q7fJLDAvxKMHdFz0M4vwpiGbU=";
   };
 
   vendorHash = null;
