From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kserve: relax python-dateutil
Date: Mon, 28 Dec 2026 13:33:39 +0000
Message-ID: <608486.patch.903bebbd0afa@nixpkgs.nixlore.dev>
In-Reply-To: <608486@nixpkgs.nixlore.dev>
References: <608486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608486/commits/903bebbd0afaef556c7c4c62ee8877289d77e2e2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kserve/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index a430a0fcdefe..53e2f8a04ca0 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -92,6 +92,7 @@ buildPythonPackage (finalAttrs: {
     "prometheus-client"
     "protobuf"
     "psutil"
+    "python-dateutil"
     "python-multipart"
     "starlette"
     "uvicorn"
