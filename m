From: =?utf-8?q?Janne_He=C3=9F?= <jannehess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sieve-connect: Package is supported everywhere
Date: Tue, 07 Aug 2018 17:13:27 +0000
Message-ID: <44627.patch.e2aa231a70a0@nixpkgs.nixlore.dev>
In-Reply-To: <44627@nixpkgs.nixlore.dev>
References: <44627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44627/commits/e2aa231a70a0043234ba886e0842a43c34bbc6ae
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software is written in Perl and hence compatible
---
 pkgs/applications/networking/sieve-connect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sieve-connect/default.nix b/pkgs/applications/networking/sieve-connect/default.nix
index 78910d1ecf6e..4888988ba69b 100644
--- a/pkgs/applications/networking/sieve-connect/default.nix
+++ b/pkgs/applications/networking/sieve-connect/default.nix
@@ -42,7 +42,7 @@
     '';
     homepage = https://github.com/philpennock/sieve-connect;
     license = licenses.bsd3;
-    platforms = platforms.unix;
+    platforms = platforms.all;
     maintainers = with maintainers; [ das_j ];
   };
 }
