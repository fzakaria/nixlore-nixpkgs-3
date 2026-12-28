From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grok-build: 1.0.112 -> 1.0.116
Date: Mon, 28 Dec 2026 16:29:35 +0000
Message-ID: <608560.patch.6d047ac602f4@nixpkgs.nixlore.dev>
In-Reply-To: <608560@nixpkgs.nixlore.dev>
References: <608560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608560/commits/6d047ac602f4e596e2e50b5ee1e5b1a8b690c3ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grok-build/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
index f5e1a912a7ec..2b37d8645828 100644
--- a/pkgs/by-name/gr/grok-build/package.nix
+++ b/pkgs/by-name/gr/grok-build/package.nix
@@ -10,7 +10,7 @@
   grok-build,
 }:
 let
-  version = "1.0.112";
+  version = "1.0.116";
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
 
@@ -26,9 +26,9 @@ let
       url = "https://x.ai/cli/grok-${version}-${upstreamPlatform}";
       hash =
         {
-          x86_64-linux = "sha256-zq/RHjn5emCLf/RnvHgwpPIQKuXKJGVEXwMsEuIjMUU=";
-          aarch64-linux = "sha256-nG309l8nmJKYJgtSvCBkBEcrK4eLgDzwlBFfusB7nSc=";
-          aarch64-darwin = "sha256-rFicWURyLwmXMeVObo7ROWTIeoREDvyX/npzEFwE29A=";
+          x86_64-linux = "sha256-lrfUNtdAXri02lrV/Z+XyQC41jF1aCqkHbEZpewcKcA=";
+          aarch64-linux = "sha256-psotDZNXm08DUDfnkeDCB5kppMkFzmGm/gN86CY28Hw=";
+          aarch64-darwin = "sha256-+aYbsoDU+ZlQVZhv8x1/gC/Uh31l/UCC4SqYyH1uCA8=";
         }
         .${system};
     }
