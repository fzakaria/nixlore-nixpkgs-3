From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] :)
Date: Sat, 15 Jul 2017 03:18:26 +0000
Message-ID: <27394.patch.ed1fead8ab4d@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/ed1fead8ab4dd0123d083cde195ab9b1e820e763
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/default.nix b/doc/default.nix
index 92f230711e69..e5f6e5397479 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -23,7 +23,7 @@ let
 
       typeDocbook = if type == false then ""
         else ''
-        <para>${type}</para>
+        <subtitle><literal>${type}</literal></subtitle>
         '';
 
     in ''
@@ -32,6 +32,7 @@ let
         ${typeDocbook}
         <para>${pos.file}:${toString pos.line}</para>
 
+
         <para>${description}</para>
 
         ${exampleDocbook}
