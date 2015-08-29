From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skydns: 2.5.0a -> 2.5.2b
Date: Sat, 29 Aug 2015 16:29:09 +0000
Message-ID: <9531.patch.e2f673e0244d@nixpkgs.nixlore.dev>
In-Reply-To: <9531@nixpkgs.nixlore.dev>
References: <9531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9531/commits/e2f673e0244d9e660d115fc60dde3b50b846cba7
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/skydns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/skydns/default.nix b/pkgs/servers/dns/skydns/default.nix
index 054c5c422e1c..c430ed4b37cc 100644
--- a/pkgs/servers/dns/skydns/default.nix
+++ b/pkgs/servers/dns/skydns/default.nix
@@ -4,7 +4,7 @@ with goPackages;
 
 buildGoPackage rec {
   name = "skydns-${version}";
-  version = "2.5.0a";
+  version = "2.5.2b";
 
   goPackagePath = "github.com/skynetservices/skydns";
 
@@ -12,7 +12,7 @@ buildGoPackage rec {
     owner = "skynetservices";
     repo = "skydns";
     rev = version;
-    sha256 = "18mw8bcz54i4yrv6pc73s3ffcj1vv9cwnn76c9k0bj1mxp1pmdl2";
+    sha256 = "01vac6bd71wky5jbd5k4a0x665bjn1cpmw7p655jrdcn5757c2lv";
   };
 
   buildInputs = with goPackages; [ go-etcd rcrowley.go-metrics influxdb go-systemd go-log dns stathat osext etcd ];
