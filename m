From: "Adam Finn Tulinius" <mail@adamtulinius.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreclr: update homepage
Date: Tue, 18 Sep 2018 10:48:05 +0000
Message-ID: <46821.patch.b3bb82c186ac@nixpkgs.nixlore.dev>
In-Reply-To: <46821@nixpkgs.nixlore.dev>
References: <46821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46821/commits/b3bb82c186aca500c4a44e339a273cbdf99e15e3
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repology reports the current homepage down for more than a month. Link to the GitHub repo instead.
---
 pkgs/development/compilers/coreclr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
index 3861501d3996..05958d523363 100644
--- a/pkgs/development/compilers/coreclr/default.nix
+++ b/pkgs/development/compilers/coreclr/default.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = https://dotnet.github.io/core/;
+    homepage = https://github.com/dotnet/core/;
     description = ".NET is a general purpose development platform";
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ kuznero ];
