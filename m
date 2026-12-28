From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] nvidia-modprobe: 615.71.09 -> 620.85.02
Date: Mon, 28 Dec 2026 03:58:26 +0000
Message-ID: <608339.patch.55677672e17d@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/55677672e17d63f18e0a692523384634ea6fc420
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035826.3uDygVMRpngYamLgmx-pdV8pplMUvCNrTM3mp4fONnw@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/by-name/nv/nvidia-modprobe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
index 70d353da38cf..708a51e5a350 100644
--- a/pkgs/by-name/nv/nvidia-modprobe/package.nix
+++ b/pkgs/by-name/nv/nvidia-modprobe/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvidia-modprobe";
-  version = "615.71.09";
+  version = "620.85.02";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-modprobe";
     tag = finalAttrs.version;
-    hash = "sha256-aj8GeAdRqX5/zSHkaqfETjklbphVR7EH1oEqABQIlOs=";
+    hash = "sha256-RgiTZbB9YJDztAMEOS7EDLg6uoEZPHWgaC2Q2txuTkA=";
   };
 
   patches = [
