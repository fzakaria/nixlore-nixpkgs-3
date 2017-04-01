From: "Vasiliy Solovey" <miltador@yandex.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] jetbrains: add alias for idea
Date: Sat, 01 Apr 2017 09:11:50 +0000
Message-ID: <24526.patch.68db8222b633@nixpkgs.nixlore.dev>
In-Reply-To: <24526@nixpkgs.nixlore.dev>
References: <24526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24526/commits/68db8222b633ff20b61199941274547d87edac9f
X-GitHub-Login: miltador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 324e2d35cfd2..48db8f47295c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -62,6 +62,7 @@ doNotDisplayTwice rec {
   gnustep-make = gnustep.make; # added 2016-7-6
   htmlTidy = html-tidy;  # added 2014-12-06
   iana_etc = iana-etc;  # added 2017-03-08
+  idea = jetbrains; # added 2017-04-03
   inherit (haskell.compiler) jhc uhc;   # 2015-05-15
   inotifyTools = inotify-tools;
   joseki = apache-jena-fuseki; # added 2016-02-28
