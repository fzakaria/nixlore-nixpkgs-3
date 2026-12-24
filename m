From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.starlette: add missing opentelemetry-api to .full
Date: Thu, 24 Dec 2026 00:52:53 +0000
Message-ID: <606722.patch.47a3b87ba154@nixpkgs.nixlore.dev>
In-Reply-To: <606722@nixpkgs.nixlore.dev>
References: <606722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606722/commits/47a3b87ba15480d0c8223ea2cb8acb5f7900ea03
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlette/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index 51a46e34061e..b6c67a74bef6 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -13,6 +13,7 @@
   # optional dependencies
   itsdangerous,
   jinja2,
+  opentelemetry-api,
   python-multipart,
   pyyaml,
   httpx,
@@ -50,6 +51,7 @@ buildPythonPackage rec {
   optional-dependencies.full = [
     itsdangerous
     jinja2
+    opentelemetry-api
     python-multipart
     pyyaml
     httpx
