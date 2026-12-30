From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.prometheus-client: add dotlambda to maintainers
Date: Wed, 30 Dec 2026 06:25:36 +0000
Message-ID: <609309.patch.58952580fa38@nixpkgs.nixlore.dev>
In-Reply-To: <609309@nixpkgs.nixlore.dev>
References: <609309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609309/commits/58952580fa38e8bc91c6312bc98f55bff4da7e84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230062536.q8Iy1pK3vxQaavdrQoSJpSq5rB-5CADmH_35HAiSoNw@z>

---
 pkgs/development/python-modules/prometheus-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
index 2db430ff0f63..f9bb8174eff1 100644
--- a/pkgs/development/python-modules/prometheus-client/default.nix
+++ b/pkgs/development/python-modules/prometheus-client/default.nix
@@ -49,6 +49,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/prometheus/client_python";
     changelog = "https://github.com/prometheus/client_python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.dotlambda ];
   };
 })
