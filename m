From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/88] temporal-cli: 1.10.4 -> 1.11.0
Date: Sun, 04 Oct 2026 18:44:57 +0000
Message-ID: <570239.patch.a294ab76a84f@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/a294ab76a84f409ea3c700ee84e8c29c5340ce9e
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
index 71cdc9fe0f6f..3bfd929a4f16 100644
--- a/pkgs/by-name/te/temporal-cli/package.nix
+++ b/pkgs/by-name/te/temporal-cli/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "temporal-cli";
-  version = "1.10.4";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eKZOJ19S/xURZ06zUwcULH1marV9MjbM5RQUPXFYil8=";
+    hash = "sha256-cAqA9/GdozB7sGbfaJWMRJwml+DdekD87LFFUy+M2pA=";
   };
 
-  vendorHash = "sha256-8njGBJoSdkbTY8+DLiAd7rKP98hzBNTwANU1cx0Z2UY=";
+  vendorHash = "sha256-UF/FRFxLYYB5tPh4woLZmbs1vMBTPCXqniEHwoOpkns=";
 
   __structuredAttrs = true;
 
