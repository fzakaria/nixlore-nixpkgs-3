From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango: 0.19.18 -> 0.19.24
Date: Thu, 24 Dec 2026 17:00:12 +0000
Message-ID: <606976.patch.ae61fd763694@nixpkgs.nixlore.dev>
In-Reply-To: <606976@nixpkgs.nixlore.dev>
References: <606976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606976/commits/ae61fd7636942ca0c4f8ce6146f59a9992c79aaa
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 5e98dd96ce4b..7b814f500c17 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -27,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.19.18";
+  version = "0.19.24";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-BqTdhyN9axwqMTAuNz+Ko+9FgAqmgYsz3LVyeq9rMwE=";
+    hash = "sha256-Oy2hRIIGZ9FlVQt6rpeju163Ht6C54/LcxDmmg2LZ8g=";
   };
 
   nativeBuildInputs = [
