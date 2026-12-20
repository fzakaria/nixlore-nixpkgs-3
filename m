From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango: 0.19.4 -> 0.19.18
Date: Sun, 20 Dec 2026 11:55:26 +0000
Message-ID: <605043.patch.21a51793caf0@nixpkgs.nixlore.dev>
In-Reply-To: <605043@nixpkgs.nixlore.dev>
References: <605043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605043/commits/21a51793caf073036b097100811be4e7d71d4664
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index d1f94cdff45f..5e98dd96ce4b 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -27,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.19.4";
+  version = "0.19.18";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-+5rVqbpXDXBmw7pcgm1+VW01U2RgDcEeewjHPBoO0qQ=";
+    hash = "sha256-BqTdhyN9axwqMTAuNz+Ko+9FgAqmgYsz3LVyeq9rMwE=";
   };
 
   nativeBuildInputs = [
