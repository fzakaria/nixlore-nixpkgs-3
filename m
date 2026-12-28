From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chawan: 0.4.4 -> 0.5.5
Date: Mon, 28 Dec 2026 15:32:57 +0000
Message-ID: <608539.patch.7ecbb9668272@nixpkgs.nixlore.dev>
In-Reply-To: <608539@nixpkgs.nixlore.dev>
References: <608539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608539/commits/7ecbb96682720dc77b7df4cba4c041fa641d9462
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chawan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index a1be427558da..82bbff407bc8 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chawan";
-  version = "0.4.4";
+  version = "0.5.5";
 
   src = fetchFromSourcehut {
     owner = "~bptato";
     repo = "chawan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MrJoBNQ4Sbx02/Cl/JdTux5UUu8ioSwRNvDxCH6gcY=";
+    hash = "sha256-bAsYpAXRmQEYDKov3pxqcP4hYRsO9jXAq4BUwF2uiww=";
   };
 
   nativeBuildInputs = [
