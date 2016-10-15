From: "derchris" <derchris@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bareos: 15.2.1 -> 15.2.4
Date: Sat, 15 Oct 2016 09:48:33 +0000
Message-ID: <19574.patch.9624080e860d@nixpkgs.nixlore.dev>
In-Reply-To: <19574@nixpkgs.nixlore.dev>
References: <19574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19574/commits/9624080e860dcdbee8eea93225791e524e59cdd6
X-GitHub-Login: derchrisuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/bareos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/bareos/default.nix b/pkgs/tools/backup/bareos/default.nix
index 79da3f8cf9bb..ffa119b3c53b 100644
--- a/pkgs/tools/backup/bareos/default.nix
+++ b/pkgs/tools/backup/bareos/default.nix
@@ -12,14 +12,14 @@ let
 in
 stdenv.mkDerivation rec {
   name = "bareos-${version}";
-  version = "15.2.1";
+  version = "15.2.4";
 
   src = fetchFromGitHub {
     owner = "bareos";
     repo = "bareos";
     rev = "Release/${version}";
     name = "${name}-src";
-    sha256 = "01vnqahzjj598jjk4y7qzfnq415jh227v40sgkrdl4qcpn76spxi";
+    sha256 = "02k6wmr2n12dc6vwda8xczmbqidg6fs8nfg9n2cwwpm3k1a21qnd";
   };
 
   nativeBuildInputs = [ pkgconfig ];
