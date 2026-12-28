From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flask-dramatiq: fix build
Date: Mon, 28 Dec 2026 15:58:07 +0000
Message-ID: <608548.patch.bef9ad7a0c41@nixpkgs.nixlore.dev>
In-Reply-To: <608548@nixpkgs.nixlore.dev>
References: <608548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608548/commits/bef9ad7a0c4141270c4b9bd456d27a220e20b667
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-dramatiq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 0b79bd134f3f..8105a28ff412 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -11,7 +11,7 @@
   hatchling,
   postgresql,
   postgresqlTestHook,
-  psycopg2,
+  psycopg,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     periodiq
     postgresql
     postgresqlTestHook
-    psycopg2
+    psycopg
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
