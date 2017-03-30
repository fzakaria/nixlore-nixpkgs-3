From: =?utf-8?q?Moritz_K=C3=BCttel?= <moritz.kuettel@wsl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add the CPAL-1.0 license
Date: Thu, 30 Mar 2017 07:07:38 +0000
Message-ID: <24466.patch.856b21a17e5e@nixpkgs.nixlore.dev>
In-Reply-To: <24466@nixpkgs.nixlore.dev>
References: <24466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24466/commits/856b21a17e5e23d1658a9f6ddfff8de0aa482838
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'Common Public Attribution License 1.0' is used
for projectlibre and required for packaging it into nixpkgs.
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 03af13b990e2..ba575c27052d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -179,6 +179,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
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
