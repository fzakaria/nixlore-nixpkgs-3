From: "Duarte David" <deltaduartedavid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coredns: Add deltaevo as maintainer
Date: Wed, 30 Jan 2019 12:01:02 +0000
Message-ID: <54930.patch.f7a16402b4df@nixpkgs.nixlore.dev>
In-Reply-To: <54930@nixpkgs.nixlore.dev>
References: <54930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54930/commits/f7a16402b4dfbe2b702542a0705a1bd604ff3ec7
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/coredns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index 76452ae9d8d0..214c3e91f0ef 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -19,6 +19,6 @@ buildGoPackage rec {
     homepage = https://coredns.io;
     description = "A DNS server that runs middleware";
     license = licenses.asl20;
-    maintainers = [ maintainers.rushmorem maintainers.rtreffer ];
+    maintainers = [ maintainers.rushmorem maintainers.rtreffer maintainers.deltaevo ];
   };
 }
