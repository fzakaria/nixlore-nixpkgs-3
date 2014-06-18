From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logstash: update to 1.3.3
Date: Wed, 18 Jun 2014 11:34:47 +0000
Message-ID: <3004.patch.d4506fd7eb4e@nixpkgs.nixlore.dev>
In-Reply-To: <3004@nixpkgs.nixlore.dev>
References: <3004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3004/commits/d4506fd7eb4e80b90523c384857e08f2e95264f2
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/logstash/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/logstash/default.nix b/pkgs/tools/misc/logstash/default.nix
index 6ee427bc5066..a613dad3ec9f 100644
--- a/pkgs/tools/misc/logstash/default.nix
+++ b/pkgs/tools/misc/logstash/default.nix
@@ -1,11 +1,11 @@
 { fetchurl }:
 
-let version = "1.2.1"; in
+let version = "1.3.3"; in
 
 fetchurl {
-  url = "https://logstash.objects.dreamhost.com/release/logstash-${version}-flatjar.jar";
+  url = "https://download.elasticsearch.org/logstash/logstash/logstash-${version}-flatjar.jar";
 
-  name = "logstash-${version}.jar";
+  name = "logstash-${version}-flatjar.jar";
 
-  sha256 = "08zfhq6klhkqapqnyzbdikgryd8bj2fp0wdb5d6dawdan5psbf6h";
+  sha256 = "a83503bd2aa32e1554b98f812d0b411fbc5f7b6b21cebb48b7d344474f2dfc6d";
 }
