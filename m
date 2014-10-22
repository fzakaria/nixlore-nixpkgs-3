From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add the Unlicense
Date: Wed, 22 Oct 2014 16:45:17 +0000
Message-ID: <4618.patch.e55df0f4a33d@nixpkgs.nixlore.dev>
In-Reply-To: <4618@nixpkgs.nixlore.dev>
References: <4618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4618/commits/e55df0f4a33d74125cdf37ee94cf0aabb7b98328
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 9546f83844c3..fd9b4eaeb315 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -285,6 +285,12 @@ rec {
 
   unfreeRedistributableFirmware = "unfree-redistributable-firmware";
 
+  unlicense = {
+    shortName = "Unlicense";
+    fullName = "Unlicense";
+    url = http://unlicense.org/;
+  };
+
   wadalab = {
     shortName = "wadalab";
     fullName = "Wadalab Font License";
