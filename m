From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gojq: 0.12.21 -> 0.12.22
Date: Fri, 01 Jan 2027 07:31:04 +0000
Message-ID: <610070.patch.ccf6898dad0f@nixpkgs.nixlore.dev>
In-Reply-To: <610070@nixpkgs.nixlore.dev>
References: <610070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610070/commits/ccf6898dad0ffcb884b5de21dff84cd4341217eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gojq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gojq/package.nix b/pkgs/by-name/go/gojq/package.nix
index b281a5297b46..51c951ba979a 100644
--- a/pkgs/by-name/go/gojq/package.nix
+++ b/pkgs/by-name/go/gojq/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gojq";
-  version = "0.12.21";
+  version = "0.12.22";
 
   src = fetchFromGitHub {
     owner = "itchyny";
     repo = "gojq";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Kvp+QRe1Bl8cAgmweqyCP3Ydjah5tCmH2VoN9/yqHrA=";
+    hash = "sha256-nfJwlm+tVK3MD4w06r5FMx8JBVNM/6PYO6e1H4r8vpE=";
   };
 
-  vendorHash = "sha256-/Grt8GUozoYu6GiVzHweyNmfnEmMoI+MrcSBw4hd5oI=";
+  vendorHash = "sha256-sb6FOZ8Yp15d1V/EwpteH0seLZAlRguVX+8DRX+3noI=";
 
   ldflags = [
     "-s"
