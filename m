From: "Mesh33" <vincent.turrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adding buildtorrent to all-packages.nix
Date: Wed, 19 Apr 2017 21:44:28 +0000
Message-ID: <25038.patch.2cef6e39e88a@nixpkgs.nixlore.dev>
In-Reply-To: <25038@nixpkgs.nixlore.dev>
References: <25038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25038/commits/2cef6e39e88a52bc602c56c1aa0b545dc9ab39a7
X-GitHub-Login: Mesh33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 690ca4c0bd43..3e7db8866c0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -707,6 +707,8 @@ with pkgs;
 
   btrbk = callPackage ../tools/backup/btrbk { };
 
+  buildtorrent = callPackage ../tools/misc/buildtorrent { };
+
   bwm_ng = callPackage ../tools/networking/bwm-ng { };
 
   byobu = callPackage ../tools/misc/byobu {
