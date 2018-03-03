From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] collectd: replace patch url
Date: Sat, 03 Mar 2018 16:53:20 +0000
Message-ID: <36257.patch.54998dd55bd8@nixpkgs.nixlore.dev>
In-Reply-To: <36257@nixpkgs.nixlore.dev>
References: <36257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36257/commits/54998dd55bd87d230681f8f56ad8588b0fc2f7c1
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/collectd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/collectd/default.nix b/pkgs/tools/system/collectd/default.nix
index 0a02773541a3..bb9fa2dd877c 100644
--- a/pkgs/tools/system/collectd/default.nix
+++ b/pkgs/tools/system/collectd/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
   # Should be included in the next release of this package
   patches = fetchpatch {
     name = "collectd_kafka_fix";
-    url = "https://patch-diff.githubusercontent.com/raw/collectd/collectd/pull/2683.patch";
+    url = "https://github.com/collectd/collectd/commit/6c2eb3ad28f08f7e774b6eaea5ae01b0857cf884.patch";
     sha256 = "14wsyj5xghij9lz7c61bzdyh45zg8pv5xn490cvbqiaci948zzv6";
   };
   configureFlags = [ "--localstatedir=/var" ];
