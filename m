From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagemon: 0.02.06 -> 0.02.07
Date: Sat, 02 Jan 2027 01:00:36 +0000
Message-ID: <610386.patch.f4236c51ec7c@nixpkgs.nixlore.dev>
In-Reply-To: <610386@nixpkgs.nixlore.dev>
References: <610386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610386/commits/f4236c51ec7c72e5a9eeec58abeb1de7b72ebbd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pagemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pagemon/package.nix b/pkgs/by-name/pa/pagemon/package.nix
index a051eee3f9da..75ff8a8c49cd 100644
--- a/pkgs/by-name/pa/pagemon/package.nix
+++ b/pkgs/by-name/pa/pagemon/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pagemon";
-  version = "0.02.06";
+  version = "0.02.07";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "pagemon";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-nlgrPGctgP6F90LTkVXVZ1MVbkr8yDF/AI+yrvnU5Hs=";
+    hash = "sha256-95csVAIPrSOxLHa1kNh6sUB5XoqALwOn5mELSHAms9w=";
   };
 
   buildInputs = [ ncurses ];
