From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosec: 2.30.0 -> 2.31.0
Date: Mon, 21 Dec 2026 14:43:20 +0000
Message-ID: <605567.patch.519d16eebadf@nixpkgs.nixlore.dev>
In-Reply-To: <605567@nixpkgs.nixlore.dev>
References: <605567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605567/commits/519d16eebadf296177d9f792f0b2b6feb1526554
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gosec/package.nix b/pkgs/by-name/go/gosec/package.nix
index bb5c3636f7d8..d0815622b071 100644
--- a/pkgs/by-name/go/gosec/package.nix
+++ b/pkgs/by-name/go/gosec/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gosec";
-  version = "2.30.0";
+  version = "2.31.0";
 
   src = fetchFromGitHub {
     owner = "securego";
     repo = "gosec";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QoO+BdNFK3gPI4yES8hSGFwxAXLLj4QfBIAWxcR6HsE=";
+    hash = "sha256-cxyupFg8ro21AAtNHf95thehfPPXqZb2evKv3DIkGyY=";
   };
 
-  vendorHash = "sha256-OI84VCRAkKsVB9AMmf1n20toBDhSL64By0pxssXqwwI=";
+  vendorHash = "sha256-yE4RRuu7MFZWL0fRG8+TsOW65m+hF/R/3rG7v06jM70=";
 
   subPackages = [
     "cmd/gosec"
