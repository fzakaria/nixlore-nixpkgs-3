From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/68] rPackages.variplex: fix build
Date: Sat, 05 Dec 2026 20:28:39 +0000
Message-ID: <598093.patch.b2422609abb4@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/b2422609abb4302fbee11776c6c5212542e07434
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202839.CKEY6GatPb83bLDQYD4tvaUeut58Fgz40NTRp3tO4KY@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0f6ecb7286a4..2ff63f9c7534 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1983,6 +1983,7 @@ let
     ];
     uqsa = [ pkgs.gsl ];
     vapour = [ pkgs.proj ];
+    variplex = [ pkgs.zlib ];
     vcfR = with pkgs; [ zlib ];
     vcfppR = with pkgs; [
       bzip2
