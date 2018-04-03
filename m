From: "nyanloutre" <paul.trehiou@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission: settings doc location changed
Date: Tue, 03 Apr 2018 20:37:20 +0000
Message-ID: <38407.patch.172ca5884be6@nixpkgs.nixlore.dev>
In-Reply-To: <38407@nixpkgs.nixlore.dev>
References: <38407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38407/commits/172ca5884be674452c105285cbd2308ca6ca31e6
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 4911a64c95d0..1cf85af2a06c 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -59,8 +59,8 @@ in
           time the service starts). String values must be quoted, integer and
           boolean values must not.
 
-          See https://trac.transmissionbt.com/wiki/EditConfigFiles for
-          documentation.
+          See https://github.com/transmission/transmission/wiki/Editing-Configuration-Files
+          for documentation.
         '';
       };
 
