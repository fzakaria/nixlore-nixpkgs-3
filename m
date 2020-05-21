From: "Paul Dufresne" <dufresnep@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add two missing enablePHP = true;
Date: Thu, 21 May 2020 11:10:49 +0000
Message-ID: <88505.patch.d9830aec3262@nixpkgs.nixlore.dev>
In-Reply-To: <88505@nixpkgs.nixlore.dev>
References: <88505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88505/commits/d9830aec32623069fc67a2fa26d8e8dc18331eb3
X-GitHub-Login: dufresnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/abstractions.xml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/configuration/abstractions.xml b/nixos/doc/manual/configuration/abstractions.xml
index df9ff2615e1a..0f79f6d855c4 100644
--- a/nixos/doc/manual/configuration/abstractions.xml
+++ b/nixos/doc/manual/configuration/abstractions.xml
@@ -37,6 +37,7 @@ let
     { adminAddr = "alice@example.org";
       forceSSL = true;
       enableACME = true;
+      enablePHP = true;
     };
 in
 {
@@ -84,6 +85,7 @@ in
           adminAddr = "alice@example.org";
           forceSSL = true;
           enableACME = true;
+          enablePHP = true;
         };
     in
       { "example.org" = (makeVirtualHost "/webroot/example.org");
