From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libressl_3_0: 3.0.1 -> 3.0.2
Date: Wed, 23 Oct 2019 17:11:10 +0000
Message-ID: <71835.patch.1126db828f40@nixpkgs.nixlore.dev>
In-Reply-To: <71835@nixpkgs.nixlore.dev>
References: <71835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71835/commits/1126db828f40e8e583ef1a12a37fd65503b76329
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 21e82c7becd6..84e97c4f6de8 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -81,7 +81,7 @@ in {
   };
 
   libressl_3_0 = generic {
-    version = "3.0.1";
-    sha256 = "1js3fddxwzafiyspif0bwmvpp1fz98mkv10q5xaagqzvjw8xnsk4";
+    version = "3.0.2";
+    sha256 = "13ir2lpxz8y1m151k7lrx306498nzfhwlvgkgv97v5cvywmifyyz";
   };
 }
