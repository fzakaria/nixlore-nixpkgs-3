From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] Improve the return type formating
Date: Sat, 15 Jul 2017 03:18:38 +0000
Message-ID: <27394.patch.b23b7fa89d5b@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/b23b7fa89d5b66b47d04f8a2cd16c1dd8959d0a6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/lib.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/lib.nix b/doc/lib.nix
index 3e31fbdd6e16..727e8ddb21e4 100644
--- a/doc/lib.nix
+++ b/doc/lib.nix
@@ -88,11 +88,11 @@ let
 
         in ''
           <refsect1 role="returnvalues">
-           <title>Return Values</title>
-           <para>
-             <type>${return.type}</type>
-             ${return.description}
-           </para>
+            <title>Return Values</title>
+            <para>Type: <type>${return.type}</type></para>
+            <para>
+              ${return.description}
+            </para>
           </refsect1>
         '';
 
