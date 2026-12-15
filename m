From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gojq: 0.12.20 -> 0.12.21
Date: Tue, 15 Dec 2026 07:42:28 +0000
Message-ID: <602669.patch.a9450aaef6c6@nixpkgs.nixlore.dev>
In-Reply-To: <602669@nixpkgs.nixlore.dev>
References: <602669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602669/commits/a9450aaef6c6729d987fafbcf1ae11f0d5fb9901
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gojq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gojq/package.nix b/pkgs/by-name/go/gojq/package.nix
index 2cf501e9cd48..b281a5297b46 100644
--- a/pkgs/by-name/go/gojq/package.nix
+++ b/pkgs/by-name/go/gojq/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gojq";
-  version = "0.12.20";
+  version = "0.12.21";
 
   src = fetchFromGitHub {
     owner = "itchyny";
     repo = "gojq";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Hg1q7xfzRzscehGkm4+N8j6ssaCrGuG9GbB2SlOhXg8=";
+    hash = "sha256-Kvp+QRe1Bl8cAgmweqyCP3Ydjah5tCmH2VoN9/yqHrA=";
   };
 
   vendorHash = "sha256-/Grt8GUozoYu6GiVzHweyNmfnEmMoI+MrcSBw4hd5oI=";
