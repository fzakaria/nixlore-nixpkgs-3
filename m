From: "George Kollias" <georgioskollias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed monetdb's gid to be the same with its id.
Date: Tue, 01 Apr 2014 17:29:21 +0000
Message-ID: <2095.patch.ec1acce4e964@nixpkgs.nixlore.dev>
In-Reply-To: <2095@nixpkgs.nixlore.dev>
References: <2095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2095/commits/ec1acce4e964c6192149a23d247931ca7cb7029a
X-GitHub-Login: geokollias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index ddf3b6bc509f..2153779ce556 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -222,7 +222,7 @@
       jenkins = 109;
       systemd-journal-gateway = 110;
       notbit = 111;
-      monetdb = 112;
+      monetdb = 115;
 
       # When adding a gid, make sure it doesn't match an existing uid.
 
