From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] python3Packages.shiny: add missing test dependency orjson
Date: Tue, 22 Dec 2026 23:11:39 +0000
Message-ID: <606194.patch.6a91ab3950e6@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/6a91ab3950e6d905715a5a6c31e4cffbef138c26
X-GitHub-Login: sarahec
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
