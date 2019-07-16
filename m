From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update nixos/modules/services/databases/postgresql.xml
Date: Tue, 16 Jul 2019 12:09:09 +0000
Message-ID: <64899.patch.205e802fd2f9@nixpkgs.nixlore.dev>
In-Reply-To: <64899@nixpkgs.nixlore.dev>
References: <64899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64899/commits/205e802fd2f9bcd5e3f08de8b3a8caef921787cb
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Mario Rodas <marsam@users.noreply.github.com>
---
 nixos/modules/services/databases/postgresql.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index 1f260befc13f..02db47568d33 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -80,7 +80,7 @@ Type "help" for help.
   <para>
    Plugins collection for each PostgreSQL version can be accessed with
    <literal>.pkgs</literal>. For example, for
-   <literal>pkgs.postgresql_11</literal> package it's plugin collection is
+   <literal>pkgs.postgresql_11</literal> package, its plugin collection is
    accessed by <literal>pkgs.postgresql_11.pkgs</literal>:
 <screen>
 <prompt>$ </prompt>nix repl '&lt;nixpkgs&gt;'
