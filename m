From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-cli: 2.43.0 -> 2.44.0
Date: Sun, 20 Dec 2026 04:41:17 +0000
Message-ID: <604939.patch.357363d2a42f@nixpkgs.nixlore.dev>
In-Reply-To: <604939@nixpkgs.nixlore.dev>
References: <604939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604939/commits/357363d2a42fea24ce46ae5191bce8e15087996b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index 59ea2c8d50ea..c11725a94a10 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -24,13 +24,13 @@ let
     if extension == "zip" then fetchzip args else fetchurl args;
 
   pname = "1password-cli";
-  version = "2.43.0";
+  version = "2.44.0";
   sources = {
-    aarch64-linux = fetch "linux_arm64" "sha256-7RdPLh0XNsnusIFDFtS0voYbOmbPzik+pMppSflgh2E=" "zip";
-    i686-linux = fetch "linux_386" "sha256-JDp4JFpNv/zZSpzrPZ3K2HoA8/RJHfpDHrkgjneazZM=" "zip";
-    x86_64-linux = fetch "linux_amd64" "sha256-FZMuZKEAhcE/3bY1xhvi8isl/FtRvccihJek9XdjbYs=" "zip";
+    aarch64-linux = fetch "linux_arm64" "sha256-OfOC3xGT99UGzXrN1yP4Qk46Wp6a1fp9YlMlglUcV+I=" "zip";
+    i686-linux = fetch "linux_386" "sha256-SYL4eo7eg3DRuGzhlo1T3Uht2bX0ArF5i6hykoPgdaQ=" "zip";
+    x86_64-linux = fetch "linux_amd64" "sha256-D8G8+2TH785JZ0GXLrr+QqO0r/X3Qgt1PKv1kEQl6Es=" "zip";
     aarch64-darwin =
-      fetch "apple_universal" "sha256-kXLAKVtulA6cmXMtheNGD8nOtCDzHLO+d6osMzVty04="
+      fetch "apple_universal" "sha256-O+0PmcDcK6fZlc8JfdiImz9WCe/vsbERMAvouDYBp1w="
         "pkg";
   };
   platforms = builtins.attrNames sources;
