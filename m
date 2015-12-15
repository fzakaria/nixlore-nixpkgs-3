From: "Lancelot SIX" <lancelot@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.slurm-llnl: 14-11-5-1 -> 15-08-5-1
Date: Tue, 15 Dec 2015 22:06:01 +0000
Message-ID: <11756.patch.8638952ededa@nixpkgs.nixlore.dev>
In-Reply-To: <11756@nixpkgs.nixlore.dev>
References: <11756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11756/commits/8638952ededa073720052c612d4154a0b0c3cc3f
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/computing/slurm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
index 57263d047237..5e55724a290c 100644
--- a/pkgs/servers/computing/slurm/default.nix
+++ b/pkgs/servers/computing/slurm/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   name = "slurm-llnl-${version}";
-  version = "14-11-5-1";
+  version = "15-08-5-1";
 
   src = fetchurl {
     url = "https://github.com/SchedMD/slurm/archive/slurm-${version}.tar.gz";
-    sha256 = "0vn2jkj83zgc4j656vm24lihapg3w3sfnzpsmynlk4r0v9cy2vcw";
+    sha256 = "05si1cn7zivggan25brsqfdw0ilvrlnhj96pwv16dh6vfkggzjr1";
   };
 
   buildInputs = [ python munge perl pam openssl mysql.lib ];
