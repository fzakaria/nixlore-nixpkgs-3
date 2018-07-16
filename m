From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospike: fix ofborg eval
Date: Mon, 16 Jul 2018 07:37:57 +0000
Message-ID: <43603.patch.798a9fc560a7@nixpkgs.nixlore.dev>
In-Reply-To: <43603@nixpkgs.nixlore.dev>
References: <43603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43603/commits/798a9fc560a7f114a9f1f544345a6be7e40b10c9
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s/maintainer/maintainers/
---
 pkgs/servers/nosql/aerospike/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/aerospike/default.nix b/pkgs/servers/nosql/aerospike/default.nix
index 324513dead90..124daa4a5ccb 100644
--- a/pkgs/servers/nosql/aerospike/default.nix
+++ b/pkgs/servers/nosql/aerospike/default.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3;
     #platforms = [ "x86_64-linux" ];  # breaks eval of nixos manual for aarch64
     platforms = platforms.linux;
-    maintainer = with maintainers; [ kalbasit ];
+    maintainers = with maintainers; [ kalbasit ];
   };
 }
