From: "Shawn Warren" <shawn.warren@rackspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocd-agent: 16.6.0-3590 -> 16.7.0-3819
Date: Wed, 10 Aug 2016 18:08:05 +0000
Message-ID: <17638.patch.697b6d2f901e@nixpkgs.nixlore.dev>
In-Reply-To: <17638@nixpkgs.nixlore.dev>
References: <17638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17638/commits/697b6d2f901eb3ebc3904af0ec3c8a0a20ccf694
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump gocd-agent version to 16.7.0-3819 and update sha256 checksum.
---
 .../tools/continuous-integration/gocd-agent/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
index 94938c2626a5..e252362a0592 100644
--- a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "gocd-agent-${version}-${rev}";
-  version = "16.6.0";
-  rev = "3590";
+  version = "16.7.0";
+  rev = "3819";
 
   src = fetchurl {
     url = "https://download.go.cd/binaries/${version}-${rev}/generic/go-agent-${version}-${rev}.zip";
-    sha256 = "ee076c62b388a6ed88d5065f18a4a96cb0d3161f693c16f920d85886d295ff27";
+    sha256 = "24cc47099d2e9cc1d3983e1ab65957316770f791632e572189b1e6c0183403b7";
   };
   meta = with stdenv.lib; {
     description = "A continuous delivery server specializing in advanced workflow modeling and visualization";
