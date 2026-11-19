From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/53] python3Packages.shiny: add missing test dependency orjson
Date: Thu, 19 Nov 2026 16:45:20 +0000
Message-ID: <590520.patch.93e754c251d4@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/93e754c251d4fd75ccc5c8b221c8f9b574499ca7
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiny/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 9e3f8b769617..05e80be07d91 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -39,6 +39,7 @@
   ollama,
   openai,
   opentelemetry-sdk,
+  orjson,
   pandas,
   polars,
   pyarrow,
@@ -107,6 +108,7 @@ buildPythonPackage (finalAttrs: {
     ollama
     openai
     opentelemetry-sdk
+    orjson
     pandas
     polars
     pyarrow
