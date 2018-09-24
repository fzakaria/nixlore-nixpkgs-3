From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnetsdk: fix indentation
Date: Mon, 24 Sep 2018 13:56:24 +0000
Message-ID: <47269.patch.cafc2a8c5aa0@nixpkgs.nixlore.dev>
In-Reply-To: <47269@nixpkgs.nixlore.dev>
References: <47269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47269/commits/cafc2a8c5aa023022b87bc6e81af8ad8b864ac59
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/sdk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
index 8a79b36d526f..d1db965bc814 100644
--- a/pkgs/development/compilers/dotnet/sdk/default.nix
+++ b/pkgs/development/compilers/dotnet/sdk/default.nix
@@ -22,9 +22,9 @@ in
     };
 
     unpackPhase = ''
-    mkdir src
-    cd src
-    tar xvzf $src
+      mkdir src
+      cd src
+      tar xvzf $src
     '';
 
     buildPhase = ''
