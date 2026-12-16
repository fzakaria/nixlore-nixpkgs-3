From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grok-build: 1.0.104 -> 1.0.112
Date: Wed, 16 Dec 2026 14:39:25 +0000
Message-ID: <603222.patch.b27c28eb9d85@nixpkgs.nixlore.dev>
In-Reply-To: <603222@nixpkgs.nixlore.dev>
References: <603222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603222/commits/b27c28eb9d85e814747f905e52a7441507da7dcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grok-build/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
index 3c7c0bf4ff76..f5e1a912a7ec 100644
--- a/pkgs/by-name/gr/grok-build/package.nix
+++ b/pkgs/by-name/gr/grok-build/package.nix
@@ -10,7 +10,7 @@
   grok-build,
 }:
 let
-  version = "1.0.104";
+  version = "1.0.112";
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
 
@@ -26,9 +26,9 @@ let
       url = "https://x.ai/cli/grok-${version}-${upstreamPlatform}";
       hash =
         {
-          x86_64-linux = "sha256-BNHWGSw+nw864bZGREMJ155vqewCu8x7pX84S40EBrE=";
-          aarch64-linux = "sha256-ABwODhyv5Z7rwQ/uBwA37+PfK5ZITlDlAmccf1qIOR0=";
-          aarch64-darwin = "sha256-x+Qc+hf/RrxwmOUstfgg+ym6xI6OmbWrokXaHtx6Shs=";
+          x86_64-linux = "sha256-zq/RHjn5emCLf/RnvHgwpPIQKuXKJGVEXwMsEuIjMUU=";
+          aarch64-linux = "sha256-nG309l8nmJKYJgtSvCBkBEcrK4eLgDzwlBFfusB7nSc=";
+          aarch64-darwin = "sha256-rFicWURyLwmXMeVObo7ROWTIeoREDvyX/npzEFwE29A=";
         }
         .${system};
     }
