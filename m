From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/72] rPackages.igblastr: fix build
Date: Sat, 05 Dec 2026 20:29:08 +0000
Message-ID: <598093.patch.b27238eb471a@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/b27238eb471a5fa69840350b1288bd348e969ea6
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202908.TQ6bpG_VSV1QB6Jw5euthNU4_uUgnGx6t-soRbpwwxU@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7c187642364b..77a0af0eb2ed 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2203,6 +2203,7 @@ let
     "gasanalyzer"
     "ggiraph"
     "iemisc"
+    "igblastr"
     "immuneSIM"
     "margaret"
     "mastif"
