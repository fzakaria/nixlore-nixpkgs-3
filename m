From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-platform-tools: 1.57 -> 1.59
Date: Fri, 23 Oct 2026 08:41:07 +0000
Message-ID: <577712.patch.d6df5abd6ca1@nixpkgs.nixlore.dev>
In-Reply-To: <577712@nixpkgs.nixlore.dev>
References: <577712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577712/commits/d6df5abd6ca146c3dfdc17f2bef37f17bbf68852
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/solana-platform-tools/package-versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/solana-platform-tools/package-versions.nix b/pkgs/by-name/so/solana-platform-tools/package-versions.nix
index d8d540750aef..5140baf3f770 100644
--- a/pkgs/by-name/so/solana-platform-tools/package-versions.nix
+++ b/pkgs/by-name/so/solana-platform-tools/package-versions.nix
@@ -19,8 +19,8 @@ let
       osx-x86_64 = "sha256-0ctxZYkgB9Ea1y/e0Wx2km5d+p/yhv49mZRAwa80p1g=";
       osx-aarch64 = "sha256-HIs69ehhThxFk5OpXFsZv7zI7ROCKhy1OfrmhHH5v7s=";
     };
-    "1.57" = {
-      linux-x86_64 = "sha256-sPevEErfcm//KmoJ6i6y8tKWXJIpX01ziMCNFA4MKwA=";
+    "1.59" = {
+      linux-x86_64 = "sha256-Y47EGmMgamEohb+oYix18XXwKjnRjzfnZbd7GfO9fgo=";
       linux-aarch64 = "sha256-8vMckyXLLQAkTfI7ShoJBOUYGc7EnTkjWj7T7iMgN10=";
       osx-x86_64 = "sha256-5vYjGxSeZK1swSYF0PmTQFzlWGKqREBsAjVjFZ+MPK8=";
       osx-aarch64 = "sha256-SMMsLsOsNym1yvH91sQUVJYSXt8EOyZisFhr+8kys0o=";
@@ -96,7 +96,7 @@ let
 in
 {
   solana-platform-tools_154 = mkPlatformTools "1.54";
-  solana-platform-tools_157 = mkPlatformTools "1.57";
+  solana-platform-tools_157 = mkPlatformTools "1.59";
 
-  solana-platform-tools_latest = mkPlatformTools "1.57";
+  solana-platform-tools_latest = mkPlatformTools "1.59";
 }
