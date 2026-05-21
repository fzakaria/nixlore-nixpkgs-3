From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] deadbeefPlugins.waveform-seekbar: fix version date
Date: Thu, 21 May 2026 14:28:38 +0000
Message-ID: <522675.patch.9201f90dc64e@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/9201f90dc64e04841a0ed6b2ffcd9f0cc8a9e171
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Jbsco/ddb_waveform_seekbar/commit/2e5ea867a77e37698524d22f41fc59ffae16e63d was made at 2024-09-13
---
 pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix b/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
index 487a17425917..b410602677d2 100644
--- a/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "deadbeef-waveform-seekbar-plugin";
-  version = "0-unstable-2024-11-13";
+  version = "0-unstable-2024-09-13";
 
   # using a fork because original throws a compilation error
   src = fetchFromGitHub {
