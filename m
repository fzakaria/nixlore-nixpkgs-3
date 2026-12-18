From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.phart: add changelog to meta
Date: Fri, 18 Dec 2026 13:12:55 +0000
Message-ID: <604210.patch.74fdf774fd53@nixpkgs.nixlore.dev>
In-Reply-To: <604210@nixpkgs.nixlore.dev>
References: <604210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604210/commits/74fdf774fd5353a149c655b5480622df3fbc262d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218131255.QCBp5gRZYSdiR46K8KOKRbYvGeS6KbXGS_8-DOl8kgo@z>

---
 pkgs/development/python-modules/phart/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
index 2908f89850a5..cad05b66ffb1 100644
--- a/pkgs/development/python-modules/phart/default.nix
+++ b/pkgs/development/python-modules/phart/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python Hierarchical ASCII Representation Tool";
     homepage = "https://github.com/scottvr/phart";
+    changelog = "https://github.com/scottvr/phart/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ b-rodrigues ];
     broken = !pythonAtLeast "3.14";
