From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paho-mqtt-c: 1.3.16 -> 1.3.17
Date: Mon, 14 Dec 2026 19:57:25 +0000
Message-ID: <602454.patch.950bfa349c06@nixpkgs.nixlore.dev>
In-Reply-To: <602454@nixpkgs.nixlore.dev>
References: <602454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602454/commits/950bfa349c06c60c38ec84177db7fbe2c99cf37e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paho-mqtt-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paho-mqtt-c/package.nix b/pkgs/by-name/pa/paho-mqtt-c/package.nix
index f69de9596191..ef6444c9ea93 100644
--- a/pkgs/by-name/pa/paho-mqtt-c/package.nix
+++ b/pkgs/by-name/pa/paho-mqtt-c/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "paho.mqtt.c";
-  version = "1.3.16";
+  version = "1.3.17";
 
   src = fetchFromGitHub {
     owner = "eclipse-paho";
     repo = "paho.mqtt.c";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ETSx3dvGP9Kjf7v8zglnUvMK6nOcgUnryJ5QUVvEgT4=";
+    hash = "sha256-RmH4txCRtTNpyWYF1qL4m5clDkClF6JrDV7Qr1tF5Co=";
   };
 
   postPatch = ''
