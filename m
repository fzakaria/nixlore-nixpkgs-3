From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] tmuxai: 2.6.0 -> 2.7.0
Date: Mon, 28 Dec 2026 00:55:57 +0000
Message-ID: <608285.patch.f84dd8203dac@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/f84dd8203dac28f12710574aa7931cff8fedc789
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
index 8a11848c2584..2cb21418370e 100644
--- a/pkgs/by-name/tm/tmuxai/package.nix
+++ b/pkgs/by-name/tm/tmuxai/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tmuxai";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "alvinunreal";
     repo = "tmuxai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VvvsKZFVm6HOigyYMGfxuqSiRG6z4mkZr+Z0s0cwoPI=";
+    hash = "sha256-9iUvEb7hXRSV14qgpueoPkPM7srZYE5u4Dny8+u077I=";
   };
 
-  vendorHash = "sha256-GGoMDyfbCOfxjzrxwTttCPQa3+O7USyNx3Ueg1sZAZ4=";
+  vendorHash = "sha256-zfvirk/2dsyDqv9izaz5x6xOF6OMfZ6z4AIFryft97c=";
 
   ldflags = [
     "-s"
