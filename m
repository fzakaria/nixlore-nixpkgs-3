From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add self as maintainer
Date: Fri, 05 May 2017 00:06:29 +0000
Message-ID: <25514.patch.4dd466bc0eae@nixpkgs.nixlore.dev>
In-Reply-To: <25514@nixpkgs.nixlore.dev>
References: <25514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25514/commits/4dd466bc0eaeb3482612250212e1dddd151b1714
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tw-rs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tw-rs/default.nix b/pkgs/misc/tw-rs/default.nix
index 05aba048837b..968ed195e5f0 100644
--- a/pkgs/misc/tw-rs/default.nix
+++ b/pkgs/misc/tw-rs/default.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
     description = "Twitter command-line interface written in rust";
     homepage = https://github.com/vmchale/tw-rs;
     license = licenses.bsd3;
-    #maintainers = with maintainers; [ gebner ];
+    maintainers = with maintainers; [ vmchale ];
     platforms = platforms.all;
   };
 }
