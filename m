From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxer-bin: 2026.1213.22759 -> 2026.1221.210856
Date: Thu, 24 Dec 2026 13:33:20 +0000
Message-ID: <606917.patch.5ad675c5f1e3@nixpkgs.nixlore.dev>
In-Reply-To: <606917@nixpkgs.nixlore.dev>
References: <606917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606917/commits/5ad675c5f1e346343b25f309b4ce5ddefde8d0f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
index 007ad6d7f4d4..5f12306139f9 100644
--- a/pkgs/by-name/fl/fluxer-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "fluxer-bin";
-  version = "2026.1213.22759";
+  version = "2026.1221.210856";
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      hash = "sha256-0mFveV3gSR+9mhuLIMYpCB8/1hWtEhVEH+euWmxhYzc=";
+      hash = "sha256-VfaZ9Urv5z5HC4zkFD7vcu0D6Vc2jbFfbfhrYrh2YG0=";
     };
     aarch64-linux = {
       arch = "arm64";
-      hash = "sha256-ZesrH1Jr8fQ5raQkf4uLMDr3UTLLwXgJphdTOZ3qzy8=";
+      hash = "sha256-1/itOzwWiaFvLCCXixsBz4OW2hdnmyqIHwP5H/JoQmc=";
     };
   };
 
