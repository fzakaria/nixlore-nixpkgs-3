From: "Patrick Winter" <patrick.winter@adfinis-sygroup.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.licenses: add Open Software License 2.0
Date: Sat, 09 Feb 2019 18:42:39 +0000
Message-ID: <55488.patch.44936c416f07@nixpkgs.nixlore.dev>
In-Reply-To: <55488@nixpkgs.nixlore.dev>
References: <55488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55488/commits/44936c416f07e33cfa4f419ad3cc343e460da8e1
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ed91b5adedbf..07957d99a15f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -541,6 +541,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "OpenSSL License";
   };
 
+  osl2 = spdx {
+    spdxId = "OSL-2.0";
+    fullName = "Open Software License 2.0";
+  };
+
   osl21 = spdx {
     spdxId = "OSL-2.1";
     fullName = "Open Software License 2.1";
