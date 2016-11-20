From: "Matthew Daiter" <matthew@nomoko.camera>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_basho_R16B03: Changed platforms to explicitly x86_64
Date: Sun, 20 Nov 2016 14:47:14 +0000
Message-ID: <20572.patch.273864aca207@nixpkgs.nixlore.dev>
In-Reply-To: <20572@nixpkgs.nixlore.dev>
References: <20572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20572/commits/273864aca207ea2674f41c165f86dd21ffef8b8f
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R16B03-1-basho.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/erlang/R16B03-1-basho.nix b/pkgs/development/interpreters/erlang/R16B03-1-basho.nix
index 9a0e3d6bc10d..cbb5f0789fa2 100644
--- a/pkgs/development/interpreters/erlang/R16B03-1-basho.nix
+++ b/pkgs/development/interpreters/erlang/R16B03-1-basho.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
       repository.
     '';
 
-    platforms = platforms.unix;
+    platforms = ["x86_64-linux" "x86_64-darwin"];
     license = stdenv.lib.licenses.asl20;
     maintainers = with maintainers; [ mdaiter ];
   };
