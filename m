From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: 1.2.6-2 -> 1.2.7-12
Date: Tue, 22 Dec 2026 10:06:44 +0000
Message-ID: <605937.patch.c46928de0800@nixpkgs.nixlore.dev>
In-Reply-To: <605937@nixpkgs.nixlore.dev>
References: <605937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605937/commits/c46928de0800765dfc52d443b7d57109223f6422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio-bionic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/package.nix b/pkgs/by-name/lm/lmstudio-bionic/package.nix
index 011e926e74df..3a33afe296c1 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/package.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio-bionic";
 
-  version_aarch64-darwin = "1.2.6-2";
-  hash_aarch64-darwin = "sha256-YwOLh7S68fHcMCBiP5f3ByVJBbpkJnwfHsiqFHc3PU8=";
-  version_x86_64-linux = "1.2.6-2";
-  hash_x86_64-linux = "sha256-D5iUVftwZMm8zLXuOYo6/0pffkJHPksRMdTILcFMwfQ=";
-  version_aarch64-linux = "1.2.6-2";
-  hash_aarch64-linux = "sha256-JNk2HDAh2+Ot1AA74hyJ2veTjh0y9OQildZH/2A1m7o=";
+  version_aarch64-darwin = "1.2.7-12";
+  hash_aarch64-darwin = "sha256-c9fjNqletT1CRjzQxla1fFJOKu53xJEPmOLtt4XK+zU=";
+  version_x86_64-linux = "1.2.7-12";
+  hash_x86_64-linux = "sha256-hov6ND+GfYoX5VwB+jQPxm7Oj2X9x/3srma+PU9MTpY=";
+  version_aarch64-linux = "1.2.7-12";
+  hash_aarch64-linux = "sha256-EMypv1+vtIU1ttSqBpzU+gSRWyB8tn6KgSZ8lOiFNGo=";
 
   meta = {
     description = "Bionic is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
