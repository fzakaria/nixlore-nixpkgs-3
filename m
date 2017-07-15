From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] Note the libgroupname in the fn output
Date: Sat, 15 Jul 2017 03:18:39 +0000
Message-ID: <27394.patch.62149bcf96c6@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/62149bcf96c6b0423c0c4e3df90261219314457d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/lib.nix b/doc/lib.nix
index 727e8ddb21e4..58ab7ef03c7f 100644
--- a/doc/lib.nix
+++ b/doc/lib.nix
@@ -99,7 +99,7 @@ let
     in ''
       <refentry xml:id="fn-${cleanId libgroupname}-${cleanId name}">
         <refnamediv>
-          <refname>${name}</refname>
+          <refname>${libgroupname}.${name}</refname>
           <refpurpose>${typeDocbook}</refpurpose>
         </refnamediv>
 
