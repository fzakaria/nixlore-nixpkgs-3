From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inventree: rm coverage
Date: Mon, 18 May 2026 08:52:00 +0000
Message-ID: <521499.patch.43b635d1626c@nixpkgs.nixlore.dev>
In-Reply-To: <521499@nixpkgs.nixlore.dev>
References: <521499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521499/commits/43b635d1626ccbe9431c84567366d59608ba0637
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index 8aae928c55a8..771b800b36e0 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -342,7 +342,6 @@ python3Packages.buildPythonApplication rec {
     pytest-django
     pytest-env
     invoke
-    coverage
     pdfminer-six
     tblib
     pytest
