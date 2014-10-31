From: "Calvin Beck" <hobbes@ualberta.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Adding serialport to Haskell libraries.
Date: Fri, 31 Oct 2014 04:12:55 +0000
Message-ID: <4743.patch.fac3ba75164d@nixpkgs.nixlore.dev>
In-Reply-To: <4743@nixpkgs.nixlore.dev>
References: <4743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4743/commits/fac3ba75164d08531d47a0558c449dacd539c134
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 3da5b0c66b4f..6787a4504f80 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2263,6 +2263,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   scrypt = callPackage ../development/libraries/haskell/scrypt {};
 
+  serialport = callPackage ../development/libraries/haskell/serialport {};
+
   securemem = callPackage ../development/libraries/haskell/securemem {};
 
   sendfile = callPackage ../development/libraries/haskell/sendfile {};
