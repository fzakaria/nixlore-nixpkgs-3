From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] minor
Date: Wed, 09 Jan 2019 22:30:27 +0000
Message-ID: <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
In-Reply-To: <53717@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717/commits/f6a708e4242d8f460b8be90d3af061554093d46b
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/soulseek/nicotine-plus/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index c2a0bec11d77..a38a9140b490 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -1,10 +1,11 @@
-{ stdenv, fetchFromGitHub, python27Packages, lib, geoip }:
+{ stdenv, fetchFromGitHub, python27Packages, geoip }:
 
 with stdenv.lib;
 
 python27Packages.buildPythonApplication rec {
   pname = "nicotine-plus";
   version = "1.4.1";
+
   src = fetchFromGitHub {
     owner = "Nicotine-Plus";
     repo = "nicotine-plus";
