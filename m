From: "Mathias Schreck" <schreck.mathias@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: 10.4.1 -> 10.5.0
Date: Thu, 21 Jun 2018 13:05:55 +0000
Message-ID: <42328.patch.7e7f286fe6af@nixpkgs.nixlore.dev>
In-Reply-To: <42328@nixpkgs.nixlore.dev>
References: <42328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42328/commits/7e7f286fe6af870acb793b02ea5b36d2fb133ace
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v10.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v10.nix b/pkgs/development/web/nodejs/v10.nix
index 07f8e3b60002..8997dbda7284 100644
--- a/pkgs/development/web/nodejs/v10.nix
+++ b/pkgs/development/web/nodejs/v10.nix
@@ -5,7 +5,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "10.4.1";
-    sha256 = "0i40mn8g71z7wildhnjp64j7fnlld32dibyq677bd4pra95migx5";
+    version = "10.5.0";
+    sha256 = "1g1kdcrhahdsrkazfl9wj25abgjvkncgwwcm2ppgj3avfi1wam3v";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ./no-xcodebuild.patch ];
   }
