From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nori-cli: 0.8.1 -> 0.9.4
Date: Mon, 09 Nov 2026 19:17:01 +0000
Message-ID: <585652.patch.c48bdc09a414@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/c48bdc09a41449b506b0ee828eb17a3451268524
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191701.kG3vS2mYb-A83SIf1E25sLzsOTubyBFBNPxxwH065y0@z>

---
 pkgs/by-name/no/nori-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index ebebbaf0aaf7..34d262a50965 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -15,11 +15,11 @@
 
 let
   pname = "nori-cli";
-  version = "0.8.1";
+  version = "0.9.4";
 
   src = fetchurl {
     url = "https://github.com/norifm/nori/releases/download/v${version}/nori-cli-${version}-linux-x86_64.tar.gz";
-    hash = "sha256-s0hRm0LEHTifGcJi/ECDajDiExXXdrcyroxZ+qw+iag=";
+    hash = "sha256-Gt8rWrfsuBPjgiWOjUu8rMBvzwgNK2kxh6BJEkiXcnQ=";
   };
 
   unpacked = stdenvNoCC.mkDerivation {
