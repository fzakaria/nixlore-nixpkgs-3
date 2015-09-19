From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add mpdscribble ID
Date: Sat, 19 Sep 2015 12:40:29 +0000
Message-ID: <9940.patch.76a294388002@nixpkgs.nixlore.dev>
In-Reply-To: <9940@nixpkgs.nixlore.dev>
References: <9940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9940/commits/76a294388002ec32a1f311807aba2dffc8301a8c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index b0e9ceea10b3..1dfd87a2bf03 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -444,6 +444,7 @@
       #dnschain = 209; #unused
       lxd = 210; # unused
       #kibana = 211;
+      mpdscribble = 212;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
