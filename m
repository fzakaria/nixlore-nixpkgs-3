From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xreader: 4.6.12 -> 4.8.0
Date: Sat, 19 Dec 2026 12:53:32 +0000
Message-ID: <604636.patch.5db92ca698c5@nixpkgs.nixlore.dev>
In-Reply-To: <604636@nixpkgs.nixlore.dev>
References: <604636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604636/commits/5db92ca698c57fa16f4be31fb7f832827182fe72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xreader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index bea24ed93510..e9b3e352717c 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xreader";
-  version = "4.6.12";
+  version = "4.8.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xreader";
     rev = finalAttrs.version;
-    hash = "sha256-V1WM6unTXwpDCkexKu4ihMpHnemW8cTfDKJCpxNgPx8=";
+    hash = "sha256-YJKls/6aiNR/uAG4RtDLI7N9b6nap+8a+f6zXuGZ1FE=";
   };
 
   nativeBuildInputs = [
