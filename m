From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.datalad: add mainProgram
Date: Tue, 29 Dec 2026 19:50:29 +0000
Message-ID: <609080.patch.a5bdd7fce373@nixpkgs.nixlore.dev>
In-Reply-To: <609080@nixpkgs.nixlore.dev>
References: <609080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609080/commits/a5bdd7fce373a10c5697b4395d3c3273988a967d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 35714310962c..b86b45e06fa9 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -198,5 +198,6 @@ buildPythonPackage (finalAttrs: {
       malik
       sarahec
     ];
+    mainProgram = "datalad";
   };
 })
