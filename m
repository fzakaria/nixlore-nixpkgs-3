From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] garden
Date: Mon, 06 Jan 2014 22:49:24 +0000
Message-ID: <1467.patch.21ada5b105aa@nixpkgs.nixlore.dev>
In-Reply-To: <1467@nixpkgs.nixlore.dev>
References: <1467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1467/commits/21ada5b105aa863a01388275d7aaf226253f9d82
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index 51af437265d5..fc91fcd3d8a8 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -35,7 +35,7 @@
 # pollute the user environment.
 ,  pythonPath ? []
 
-, meta ? {} 
+, meta ? {}
 
 , ... } @ attrs:
 
