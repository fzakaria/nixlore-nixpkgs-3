From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trustme: add dotlambda to maintainers
Date: Wed, 30 Dec 2026 03:29:51 +0000
Message-ID: <609259.patch.72020b76da83@nixpkgs.nixlore.dev>
In-Reply-To: <609259@nixpkgs.nixlore.dev>
References: <609259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609259/commits/72020b76da8311c15b7c8c0f2ee92704843ec5f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trustme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
index 8d47b117590f..cff372272b51 100644
--- a/pkgs/development/python-modules/trustme/default.nix
+++ b/pkgs/development/python-modules/trustme/default.nix
@@ -49,5 +49,6 @@ buildPythonPackage (finalAttrs: {
       asl20
     ];
     mainProgram = "trustme";
+    maintainers = [ lib.maintainers.dotlambda ];
   };
 })
