From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] couchdb3: 3.5.2 -> 3.5.4
Date: Sat, 10 Oct 2026 12:51:20 +0000
Message-ID: <572477.patch.9e17f648c8ee@nixpkgs.nixlore.dev>
In-Reply-To: <572477@nixpkgs.nixlore.dev>
References: <572477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572477/commits/9e17f648c8eecbe7f80ed207b87a1e184d34a071
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/couchdb3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/couchdb3/package.nix b/pkgs/by-name/co/couchdb3/package.nix
index 0e6c4e920fca..18cc977abfb9 100644
--- a/pkgs/by-name/co/couchdb3/package.nix
+++ b/pkgs/by-name/co/couchdb3/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "couchdb";
-  version = "3.5.2";
+  version = "3.5.4";
 
   src = fetchurl {
     url = "mirror://apache/couchdb/source/${version}/apache-${pname}-${version}.tar.gz";
-    hash = "sha256-5WEQKqrf3aHkmebp4S0kc0MykbYIvNOQvLz1kLu2z2g=";
+    hash = "sha256-y2c69WIbuUXW3XKrK2NRP7hZtdvxOZV8d4Mf95+xbKQ=";
   };
 
   postPatch = ''
