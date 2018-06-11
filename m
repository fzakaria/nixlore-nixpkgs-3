From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/zfs: grammar nit
Date: Mon, 11 Jun 2018 15:38:54 +0000
Message-ID: <41846.patch.78e6c0d56741@nixpkgs.nixlore.dev>
In-Reply-To: <41846@nixpkgs.nixlore.dev>
References: <41846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41846/commits/78e6c0d56741bafbbfdb079228a1f5e577c06bbb
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 85c31dbd5b0b..e9b7a6110a16 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -176,7 +176,7 @@ in
           interactive prompt (keylocation=prompt) and from a file
           (keylocation=file://). Note that for data pools the encryption key can
           be only loaded from a file and not via interactive prompt since the
-          import is processed in an background systemd service.
+          import is processed in a background systemd service.
         '';
       };
 
