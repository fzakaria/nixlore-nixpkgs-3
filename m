From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartoMinimal: 1.11.9 -> 1.11.10
Date: Mon, 21 Dec 2026 20:17:22 +0000
Message-ID: <605690.patch.b431bc5ea71f@nixpkgs.nixlore.dev>
In-Reply-To: <605690@nixpkgs.nixlore.dev>
References: <605690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605690/commits/b431bc5ea71f40742372b7261da677675bbef2db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarto/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index de3489db84bd..d0512716526e 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -53,7 +53,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarto";
-  version = "1.11.9";
+  version = "1.11.10";
 
   src =
     finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
@@ -161,16 +161,16 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       x86_64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
-        hash = "sha256-nQN7qjs4/6xyF+3KHS5TdgsPq01XSSIHQKMgVuA6FTA=";
+        hash = "sha256-I+lcsgDHKfKztzJp2iHMbgHowmfAcrtaGcGXe4e/WRw=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-arm64.tar.gz";
-        hash = "sha256-ipbaiQJsjLoPwmB/YtmYNuroxbZUZbXUdq8W9UwQ0ZE=";
+        hash = "sha256-rsSBN50gnS8mJ4yqvr8JnNXVTuVx/kkDj+VIGnm5TkU=";
       };
       # the macOS asset is a universal binary carrying both architectures
       aarch64-darwin = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-macos.tar.gz";
-        hash = "sha256-n8JIgfY3YS2A7b8W1i8BAB/HlFqaDGrCRxmQApAeCm0=";
+        hash = "sha256-qjdLWpyleWmJMtqgDjML9TkX+AQ7+WNoXOEmt9UfqG8=";
       };
     };
 
