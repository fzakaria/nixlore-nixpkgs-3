From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/systemd/tmpfiles: fix typo in imported credential name
Date: Thu, 31 Dec 2026 01:29:33 +0000
Message-ID: <609670.patch.41b7c7321e56@nixpkgs.nixlore.dev>
In-Reply-To: <609670@nixpkgs.nixlore.dev>
References: <609670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609670/commits/41b7c7321e564d08d611502fc0a583b28feda60a
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/tmpfiles.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index cff071c577a8..2f3fd32506a3 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -277,7 +277,7 @@ in
         SuccessExitStatus = "DATAERR CANTCREAT";
         ImportCredential = [
           "tmpfiles.*"
-          "loging.motd"
+          "login.motd"
           "login.issue"
           "network.hosts"
           "ssh.authorized_keys.root"
