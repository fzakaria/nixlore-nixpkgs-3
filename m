From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] NixOS Snapper: fixed typo
Date: Wed, 05 Jul 2017 14:56:59 +0000
Message-ID: <27154.patch.b9b8dacf8477@nixpkgs.nixlore.dev>
In-Reply-To: <27154@nixpkgs.nixlore.dev>
References: <27154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27154/commits/b9b8dacf8477c7841f8345203c632767a3624976
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index b3a26b5e9355..03325baa7370 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -62,7 +62,7 @@ in
             type = types.path;
             description = ''
               Path of the subvolume or mount point.
-              This path is a subvolume and has to contain a subvolumed named
+              This path is a subvolume and has to contain a subvolume named
               .snapshots.
               See also man:snapper(8) section PERMISSIONS.
             '';
