From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra: remove myself from maintainers
Date: Tue, 29 Aug 2017 18:31:32 +0000
Message-ID: <28702.patch.51d138f401c9@nixpkgs.nixlore.dev>
In-Reply-To: <28702@nixpkgs.nixlore.dev>
References: <28702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28702/commits/51d138f401c9f2564e4032e84f20a65ca14fde8a
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/cassandra/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index 848d181867ed..f5f29bcdac78 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -65,6 +65,6 @@ stdenv.mkDerivation rec {
     description = "A massively scalable open source NoSQL database";
     platforms = platforms.unix;
     license = licenses.asl20;
-    maintainers = with maintainers; [ nckx rushmorem cransom ];
+    maintainers = with maintainers; [ nckx cransom ];
   };
 }
