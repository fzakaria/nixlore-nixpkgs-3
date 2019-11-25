From: "Lassi Haasio" <ilikeavocadoes@hush.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: nixos: update system.stateVersion disclaimer
Date: Mon, 25 Nov 2019 11:36:26 +0000
Message-ID: <74138.patch.e80252b9523f@nixpkgs.nixlore.dev>
In-Reply-To: <74138@nixpkgs.nixlore.dev>
References: <74138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74138/commits/e80252b9523f715f8aca89fbb2c8481128ea7ff4
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index e4db39b5c810..936817ea90ba 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -162,7 +162,7 @@ in
         # This value determines the NixOS release with which your system is to be
         # compatible, in order to avoid breaking some software such as database
         # servers. You should change this only after NixOS release notes say you
-        # should.
+        # should. You should never need to change this.
         system.stateVersion = "${config.system.nixos.release}"; # Did you read the comment?
 
       }
