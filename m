From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: 1.0.125 -> 1.0.129
Date: Wed, 23 Dec 2026 16:33:12 +0000
Message-ID: <606539.patch.68bac10d27d4@nixpkgs.nixlore.dev>
In-Reply-To: <606539@nixpkgs.nixlore.dev>
References: <606539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606539/commits/68bac10d27d4dd6e3e06b32f393b31b35dca3437
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 22e1eea60fa1..3b6ed21571f7 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -23,15 +23,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "github-copilot-cli";
-  version = "1.0.125";
+  version = "1.0.129";
 
   src = fetchurl {
     url = "https://github.com/github/copilot-cli/releases/download/v${finalAttrs.version}/github-copilot-${finalAttrs.version}-${platform}.tgz";
     hash =
       {
-        "aarch64-darwin" = "sha256-nnR9Fv5y3LWHG+4dAgMxZgb7HIRbSmNjr3tTEzK9qjM=";
-        "x86_64-linux" = "sha256-yKCTNkHkVrhSHAAchZ0O/F+Pk5ZVhdIMK10syWQHYQ4=";
-        "aarch64-linux" = "sha256-pUOm7FdbAPOM3zxaDlh8oRZ6OYL3y0BeUv/zajiagfU=";
+        "aarch64-darwin" = "sha256-Fbb7Lz6zhGAiHdANbfQL9q5PLwUiIDkZISegppgpPZQ=";
+        "x86_64-linux" = "sha256-ECSnsuUldhc7sHdzoZB404UAEQ9G1y7GsWfeGAIPngM=";
+        "aarch64-linux" = "sha256-JlELMY89Jg8x8RFArRiy1un4gZ42l5PMo8JdH1LFO1g=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
