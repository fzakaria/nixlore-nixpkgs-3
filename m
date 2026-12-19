From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! python3Packages.shiny: 1.9.0 -> 1.11.0
Date: Sat, 19 Dec 2026 23:27:35 +0000
Message-ID: <604849.patch.eb3f41010f14@nixpkgs.nixlore.dev>
In-Reply-To: <604849@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849/commits/eb3f41010f146cfc25e23388cc2d15eef8a7bcd9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiny/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index e5e8de89f7f3..2ce26a543698 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -33,13 +33,15 @@
   # tests
   anthropic,
   cacert,
-  google-generativeai,
+  faicons,
+  jinja2,
   langchain-core,
   ollama,
   openai,
   opentelemetry-sdk,
   pandas,
   polars,
+  pyarrow,
   pytest-asyncio,
   pytest-playwright,
   pytest-rerunfailures,
@@ -77,6 +79,7 @@ buildPythonPackage (finalAttrs: {
     packaging
     platformdirs
     prompt-toolkit
+    pyarrow
     python-multipart
     questionary
     setuptools
@@ -99,7 +102,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     anthropic
-    google-generativeai
+    faicons
+    jinja2
     langchain-core
     ollama
     openai
