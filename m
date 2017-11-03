From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove trailing line
Date: Fri, 03 Nov 2017 21:48:37 +0000
Message-ID: <31209.patch.3a63fc1258bc@nixpkgs.nixlore.dev>
In-Reply-To: <31209@nixpkgs.nixlore.dev>
References: <31209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31209/commits/3a63fc1258bcd4576e20af36ad683f18224da0e5
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 2445753ff045..a12c835dd9bf 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -297,7 +297,6 @@ stdenv.mkDerivation {
         fi
 
         local ldflagsBefore=(-dynamic-linker "$dynamicLinker")
-
     '') + ''
       fi
 
