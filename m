From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nats-server: 2.15.3 -> 2.15.4
Date: Tue, 15 Dec 2026 16:51:48 +0000
Message-ID: <602854.patch.307359c1e41f@nixpkgs.nixlore.dev>
In-Reply-To: <602854@nixpkgs.nixlore.dev>
References: <602854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602854/commits/307359c1e41f38328e76cf8d4ed0499c671c15ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nats-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nats-server/package.nix b/pkgs/by-name/na/nats-server/package.nix
index 0fe09a7502a0..bffe6e376512 100644
--- a/pkgs/by-name/na/nats-server/package.nix
+++ b/pkgs/by-name/na/nats-server/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nats-server";
-  version = "2.15.3";
+  version = "2.15.4";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "nats-server";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-y8MFiXGQbN97I98VTHvdPd9LhIOYqMxWkQKvSKfNJDA=";
+    hash = "sha256-SU1qi6/xgWCyhE07tRhfkYzdXMGxtEVV7r2aCoZ6dW8=";
   };
 
-  vendorHash = "sha256-nMHz85wLPZAaEmyqSjQmna+ksdiXepb3zP2ZpXs0o6Q=";
+  vendorHash = "sha256-yqMaVFTmQmBqjMzCtGlfNR9phjdhLSyzm37uAwfX5so=";
 
   doCheck = false;
 
