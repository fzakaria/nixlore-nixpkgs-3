From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] licenses: add ntp license
Date: Wed, 26 Jun 2019 18:02:28 +0000
Message-ID: <63821.patch.923bbf57e3c1@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821/commits/923bbf57e3c19e12508c37f4d0d17458086a3c10
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 986b7fa1fdd9..24d7c7b117f1 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -546,6 +546,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     fullName = "Non-Profit Open Software License 3.0";
   };
 
+  ntp = spdx {
+    spdxId = "NTP";
+    fullName = "NTP License";
+  };
+
   ocamlpro_nc = {
     fullName = "OCamlPro Non Commercial license version 1";
     url = "https://alt-ergo.ocamlpro.com/http/alt-ergo-2.2.0/OCamlPro-Non-Commercial-License.pdf";
