From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arsenal: fix pname for MetadataCheck
Date: Sat, 02 Jan 2027 07:34:27 +0000
Message-ID: <610471.patch.d92c2baf692e@nixpkgs.nixlore.dev>
In-Reply-To: <610471@nixpkgs.nixlore.dev>
References: <610471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610471/commits/d92c2baf692e4a70ee89d2f1eab3ee1d4a8a792e
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arsenal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arsenal/package.nix b/pkgs/by-name/ar/arsenal/package.nix
index ac65eb8721b2..cfd2567957a1 100644
--- a/pkgs/by-name/ar/arsenal/package.nix
+++ b/pkgs/by-name/ar/arsenal/package.nix
@@ -6,7 +6,7 @@
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "arsenal";
+  pname = "arsenal-cli";
   version = "1.2.7";
   pyproject = true;
 
