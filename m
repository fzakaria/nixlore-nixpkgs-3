From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol4: fix invalid gitpython version
Date: Mon, 14 Dec 2026 21:48:16 +0000
Message-ID: <602507.patch.d7528e41cf56@nixpkgs.nixlore.dev>
In-Reply-To: <602507@nixpkgs.nixlore.dev>
References: <602507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602507/commits/d7528e41cf56dc58b8a90abe06b639a1982a07f4
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol4/package.nix b/pkgs/by-name/ex/exegol4/package.nix
index 8419c0bb48cf..22ae5815d7a8 100644
--- a/pkgs/by-name/ex/exegol4/package.nix
+++ b/pkgs/by-name/ex/exegol4/package.nix
@@ -19,6 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "argcomplete"
     "docker"
+    "gitpython"
     "requests"
     "rich"
   ];
