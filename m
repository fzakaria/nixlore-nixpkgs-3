From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Change coreclr package maintainer
Date: Fri, 06 Oct 2017 10:10:26 +0000
Message-ID: <30156.patch.f743e5f12734@nixpkgs.nixlore.dev>
In-Reply-To: <30156@nixpkgs.nixlore.dev>
References: <30156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30156/commits/f743e5f12734e15b916c7ffda4890a7bd24ff487
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/coreclr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
index b4ea20460854..77218018cd8f 100644
--- a/pkgs/development/compilers/coreclr/default.nix
+++ b/pkgs/development/compilers/coreclr/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     homepage = http://dotnet.github.io/core/;
     description = ".NET is a general purpose development platform";
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ obadz ];
+    maintainers = with maintainers; [ kuznero ];
     license = licenses.mit;
   };
 }
