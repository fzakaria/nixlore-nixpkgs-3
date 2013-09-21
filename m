From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logstash: update to 1.1.2
Date: Sat, 21 Sep 2013 14:34:07 +0000
Message-ID: <998.patch.6630a35d3910@nixpkgs.nixlore.dev>
In-Reply-To: <998@nixpkgs.nixlore.dev>
References: <998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/998/commits/6630a35d3910fd692038bf3a14a32b5dad477a11
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/logstash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/logstash/default.nix b/pkgs/tools/misc/logstash/default.nix
index b273e4630a3f..6ee427bc5066 100644
--- a/pkgs/tools/misc/logstash/default.nix
+++ b/pkgs/tools/misc/logstash/default.nix
@@ -1,11 +1,11 @@
 { fetchurl }:
 
-let version = "1.1.0"; in
+let version = "1.2.1"; in
 
 fetchurl {
-  url = "http://semicomplete.com/files/logstash/logstash-${version}-monolithic.jar";
+  url = "https://logstash.objects.dreamhost.com/release/logstash-${version}-flatjar.jar";
 
   name = "logstash-${version}.jar";
 
-  sha256 = "03s9g2appsmdg973212dl37ldws36fgsvxi9w1lxbvmmclc4k7vc";
+  sha256 = "08zfhq6klhkqapqnyzbdikgryd8bj2fp0wdb5d6dawdan5psbf6h";
 }
