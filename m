From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nori: update to 0.8.1
Date: Mon, 09 Nov 2026 19:16:57 +0000
Message-ID: <585652.patch.1aaed0e99eec@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/1aaed0e99eec1004cea5e826726d14c2c070b9d5
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191657.EZE7fiE9wM23BYl1z6xjKHPW9Kd98a9RagG_YOM7_wo@z>

---
 pkgs/by-name/no/nori-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index c3b4ec3afaba..73ad03a34a9b 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -15,11 +15,11 @@
 
 let
   pname = "nori-cli";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchurl {
     url = "https://github.com/norifm/nori/releases/download/v${version}/nori-cli-${version}-linux-x86_64.tar.gz";
-    hash = "sha256-lc7VlWSjBM/EHO2HcAkkreBaJFvJwy3ymhDdxbUt+kk=";
+    hash = "sha256-s0hRm0LEHTifGcJi/ECDajDiExXXdrcyroxZ+qw+iag=";
   };
 
   unpacked = stdenvNoCC.mkDerivation {
