From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add cc-pddc
Date: Fri, 18 Dec 2026 21:10:04 +0000
Message-ID: <604405.patch.cdba5a8f653b@nixpkgs.nixlore.dev>
In-Reply-To: <604405@nixpkgs.nixlore.dev>
References: <604405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604405/commits/cdba5a8f653be6cb1fe27a32a1637e09dab69609
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://spdx.org/licenses/CC-PDDC.html
---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index afc7f6a66e21..2ea18af306d2 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -448,6 +448,11 @@ lib.mapAttrs mkLicense (
       fullName = "Creative Commons Attribution Share Alike 4.0";
     };
 
+    cc-pddc = {
+      spdxId = "CC-PDDC";
+      fullName = "Creative Commons Public Domain Dedication and Certification";
+    };
+
     cc-sa-10 = {
       spdxId = "CC-SA-1.0";
       fullName = "Creative Commons Share Alike 1.0";
