From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdoc: 0.30.7 -> 1.3.0
Date: Sun, 06 Sep 2026 01:56:19 +0000
Message-ID: <560389.patch.e4d05c846110@nixpkgs.nixlore.dev>
In-Reply-To: <560389@nixpkgs.nixlore.dev>
References: <560389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560389/commits/e4d05c8461103228e4ea32652558846111736584
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmdoc/package.nix b/pkgs/by-name/mm/mmdoc/package.nix
index 247971cc9094..604c6a9f5752 100644
--- a/pkgs/by-name/mm/mmdoc/package.nix
+++ b/pkgs/by-name/mm/mmdoc/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmdoc";
-  version = "0.30.7";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "ryantm";
     repo = "mmdoc";
     tag = finalAttrs.version;
-    hash = "sha256-gKqVduAEjC/OOl8btGhrpvo7fK/zJyv6F5BdZyc+E/4=";
+    hash = "sha256-tIvm5cnNwkUvaxpt8KB4pY8XyVdEZS347QPlB1W1NkA=";
   };
 
   nativeBuildInputs = [
