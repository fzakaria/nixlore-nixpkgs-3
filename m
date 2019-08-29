From: "Okinan" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/hydron: remove static uid and gid
Date: Thu, 29 Aug 2019 01:01:03 +0000
Message-ID: <67666.patch.dbdf8f154f34@nixpkgs.nixlore.dev>
In-Reply-To: <67666@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666/commits/dbdf8f154f343280b0a204fc1c08e8b462f3e1b6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 3e8a5b07a5ed..82f835247b76 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -322,7 +322,7 @@
       hdfs = 295;
       mapred = 296;
       hadoop = 297;
-      hydron = 298;
+      # hydron = 298; # removed 2019-10-15
       cfssl = 299;
       cassandra = 300;
       qemu-libvirtd = 301;
@@ -623,7 +623,7 @@
       hdfs = 295;
       mapred = 296;
       hadoop = 297;
-      hydron = 298;
+      # hydron = 298; # removed 2019-10-15
       cfssl = 299;
       cassandra = 300;
       qemu-libvirtd = 301;
