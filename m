From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] jq: update links
Date: Mon, 21 Dec 2026 23:12:23 +0000
Message-ID: <605757.patch.031ba63fe296@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/031ba63fe29662e96d05f4749d9b9b1d3f416567
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 477079fbf954..afd26c2c2aed 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -122,8 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     changelog = "https://github.com/jqlang/jq/releases/tag/jq-${finalAttrs.version}";
     description = "Lightweight and flexible command-line JSON processor";
-    homepage = "https://jqlang.github.io/jq/";
-    downloadPage = "https://jqlang.github.io/jq/download/";
+    homepage = "https://jqlang.org/";
+    downloadPage = "https://jqlang.org/download/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       raskin
