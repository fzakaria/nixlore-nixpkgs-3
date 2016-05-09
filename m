From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] -whitespace
Date: Mon, 09 May 2016 09:37:16 +0000
Message-ID: <15317.patch.a389ac5726ed@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/a389ac5726ed2a6f5ac52a3eda6b53e6776b5209
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/mongodb.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/roles/mongodb.nix b/nixos/modules/flyingcircus/roles/mongodb.nix
index 66f3ceeccda2..1420b41689a3 100644
--- a/nixos/modules/flyingcircus/roles/mongodb.nix
+++ b/nixos/modules/flyingcircus/roles/mongodb.nix
@@ -53,7 +53,6 @@ in
       %sensuclient ALL=(mongodb) ALL
     '';
 
-
     environment.etc."local/mongodb/README.txt".text = ''
         Put your local mongodb configuration into `mongodb.conf` here.
         It will be joined with the basic config.
