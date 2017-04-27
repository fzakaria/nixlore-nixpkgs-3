From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Remove eol spaces
Date: Thu, 27 Apr 2017 16:44:13 +0000
Message-ID: <25271.patch.2e068f3ae383@nixpkgs.nixlore.dev>
In-Reply-To: <25271@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271/commits/2e068f3ae3836a0792d9f12be81bab1165502335
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/tahoe.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index e3b539a91e84..0855d7dff604 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -242,9 +242,9 @@ in
             };
             preStart = ''
               if [ ! -d "${lib.escapeShellArg nodedir}" ]; then
-                mkdir -p /var/db/tahoe-lafs 
+                mkdir -p /var/db/tahoe-lafs
                 tahoe create-introducer "${lib.escapeShellArg nodedir}"
-              fi 
+              fi
 
               # Tahoe has created a predefined tahoe.cfg which we must now
               # scribble over.
