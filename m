From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installation-cd: add wget
Date: Fri, 10 Jan 2014 19:55:02 +0000
Message-ID: <1491.patch.a239e464c3b5@nixpkgs.nixlore.dev>
In-Reply-To: <1491@nixpkgs.nixlore.dev>
References: <1491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1491/commits/a239e464c3b5e5aa0ff82ed11e21db4fae05f738
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index 20b808c29e08..827b59e081ba 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -22,6 +22,7 @@
     pkgs.sshfsFuse
     pkgs.socat
     pkgs.screen
+    pkgs.wget
 
     # Hardware-related tools.
     pkgs.sdparm
