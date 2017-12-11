From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: add CPAL-1.0 license
Date: Mon, 11 Dec 2017 19:32:57 +0000
Message-ID: <32575.patch.c73dabe488ca@nixpkgs.nixlore.dev>
In-Reply-To: <32575@nixpkgs.nixlore.dev>
References: <32575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32575/commits/c73dabe488ca12eb35e668a403ac14c3c46cd1cc
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 1f2c448470b3..a8c6fc43b9c4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -169,6 +169,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName  = "CeCILL-C Free Software License Agreement";
   };
 
+  cpal10 = spdx {
+    spdxId = "CPAL-1.0";
+    fullName = "Common Public Attribution License 1.0";
+  };
+
   cpl10 = spdx {
     spdxId = "CPL-1.0";
     fullName = "Common Public License 1.0";
