From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubeshark: 53.6.0 -> 53.7.0
Date: Fri, 01 Jan 2027 05:32:00 +0000
Message-ID: <610058.patch.0e25b3b6e35e@nixpkgs.nixlore.dev>
In-Reply-To: <610058@nixpkgs.nixlore.dev>
References: <610058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610058/commits/0e25b3b6e35e470049c97dd907123c9e48548e06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeshark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubeshark/package.nix b/pkgs/by-name/ku/kubeshark/package.nix
index 4b1546d9e4ea..9c6a9873716d 100644
--- a/pkgs/by-name/ku/kubeshark/package.nix
+++ b/pkgs/by-name/ku/kubeshark/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubeshark";
-  version = "53.6.0";
+  version = "53.7.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "kubeshark";
     repo = "kubeshark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2JF4tL4dyC0AcImhsF4ave9ZvI7YVM7g7wCVh5BI06g=";
+    hash = "sha256-hMqv2fxyFayqGwNyPZpQN4axRqDfY/OZQrG3LFvEB8g=";
   };
 
-  vendorHash = "sha256-mJfjiVyKVGB410ned2E13i35mAN0XrPNERUa+MAzF58=";
+  vendorHash = "sha256-Q0LFX8ofKcXj9R+DiZXi7YXZJlo8RWAwokz72xW4lCw=";
 
   ldflags =
     let
