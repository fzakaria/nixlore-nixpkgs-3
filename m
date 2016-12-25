From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/88] nixos/storage: Add sizes to sizeUnit descriptions
Date: Sun, 25 Dec 2016 06:10:38 +0000
Message-ID: <21403.patch.00e5ecf968b0@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/00e5ecf968b01b4f0181d8f8ab152c42fe0e48c4
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sizes relative to the corresponding smaller units.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index 0354fa54ce97..7190dbb15621 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -5,22 +5,22 @@ let
 
   sizeUnits = {
     b = "byte";
-    kib = "kibibyte";
-    mib = "mebibyte";
-    gib = "gibibyte";
-    tib = "tebibyte";
-    pib = "pebibyte";
-    eib = "exbibyte";
-    zib = "zebibyte";
-    yib = "yobibyte";
-    kb = "kilobyte";
-    mb = "megabyte";
-    gb = "gigabyte";
-    tb = "terabyte";
-    pb = "petabyte";
-    eb = "exabyte";
-    zb = "zettabyte";
-    yb = "yottabyte";
+    kib = "kibibyte (1024 bytes)";
+    mib = "mebibyte (1024 kibibytes)";
+    gib = "gibibyte (1024 mebibytes)";
+    tib = "tebibyte (1024 gibibytes)";
+    pib = "pebibyte (1024 tebibytes)";
+    eib = "exbibyte (1024 pebibytes)";
+    zib = "zebibyte (1024 exbibytes)";
+    yib = "yobibyte (1024 zebibytes)";
+    kb = "kilobyte (1000 bytes)";
+    mb = "megabyte (1000 kilobytes)";
+    gb = "gigabyte (1000 megabytes)";
+    tb = "terabyte (1000 gigabytes)";
+    pb = "petabyte (1000 terabytes)";
+    eb = "exabyte (1000 petabytes)";
+    zb = "zettabyte (1000 exabytes)";
+    yb = "yottabyte (1000 zettabytes)";
   };
 
   /* Return a string enumerating the list of `valids' in a way to be more
