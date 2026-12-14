From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackit-cli: 0.78.1 -> 0.80.0
Date: Mon, 14 Dec 2026 05:50:06 +0000
Message-ID: <602194.patch.597289087e8f@nixpkgs.nixlore.dev>
In-Reply-To: <602194@nixpkgs.nixlore.dev>
References: <602194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602194/commits/597289087e8f6d88bf7db7cff793ebe24639d698
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix
index 5a83269a9efe..ddc33787d027 100644
--- a/pkgs/by-name/st/stackit-cli/package.nix
+++ b/pkgs/by-name/st/stackit-cli/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "stackit-cli";
-  version = "0.78.1";
+  version = "0.80.0";
 
   src = fetchFromGitHub {
     owner = "stackitcloud";
     repo = "stackit-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x2BU3PvnAOuHLMgC8LEkN1I+qqsSaa5lwCsgZ1AXYeY=";
+    hash = "sha256-jKgIbiUvVjQgX9aztZq98I+ZauSukgzBGzQWtMW9Y4o=";
   };
 
-  vendorHash = "sha256-sq+Bqh6w9yPj732aXUPsf4hkb5IvvVUUF4DSQ+AXMyY=";
+  vendorHash = "sha256-pBcViTrV0ZW0vFvODdcGuuEvjUfuRsxyhgvZCEmvNUM=";
 
   subPackages = [ "." ];
 
