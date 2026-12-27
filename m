From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypi-mirror: fix pname for metadata check
Date: Sun, 27 Dec 2026 22:12:10 +0000
Message-ID: <608240.patch.c9594c6890d6@nixpkgs.nixlore.dev>
In-Reply-To: <608240@nixpkgs.nixlore.dev>
References: <608240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608240/commits/c9594c6890d67a34fe110800b06bbe3c934fe81c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pypi-mirror/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pypi-mirror/package.nix b/pkgs/by-name/py/pypi-mirror/package.nix
index 94a824e8e7a6..d45e70880da3 100644
--- a/pkgs/by-name/py/pypi-mirror/package.nix
+++ b/pkgs/by-name/py/pypi-mirror/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "pypi-mirror";
+  pname = "python-pypi-mirror";
   version = "5.2.1";
   pyproject = true;
 
