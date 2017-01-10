From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add apache2 license
Date: Tue, 10 Jan 2017 16:31:17 +0000
Message-ID: <21781.patch.b90186d35184@nixpkgs.nixlore.dev>
In-Reply-To: <21781@nixpkgs.nixlore.dev>
References: <21781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21781/commits/b90186d35184a152893eb36e226a48709c2ea3d3
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index e5784ce22022..bc37350d56df 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -40,6 +40,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     url = http://developer.amd.com/amd-license-agreement/;
   };
 
+  apache2 = spdx {
+    spdxId = "Apache-2.0";
+    fullName = "Apache License 2.0";
+  };
+
   apsl20 = spdx {
     spdxId = "APSL-2.0";
     fullName = "Apple Public Source License 2.0";
