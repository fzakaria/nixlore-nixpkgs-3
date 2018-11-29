From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libpcap: fix hash for v1.9.0
Date: Thu, 29 Nov 2018 08:48:10 +0000
Message-ID: <51216.patch.b4656c0812ee@nixpkgs.nixlore.dev>
In-Reply-To: <51216@nixpkgs.nixlore.dev>
References: <51216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51216/commits/b4656c0812ee9dd30e845167551e5955e9c02e8a
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpcap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
index 644912fd320c..62b8126dbc79 100644
--- a/pkgs/development/libraries/libpcap/default.nix
+++ b/pkgs/development/libraries/libpcap/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.tcpdump.org/release/${name}.tar.gz";
-    sha256 = "18sw7nr97gfjr2rg0k82zlcllpy0ymqdknh3a2kf8qaqg100h7m4";
+    sha256 = "06bhydl4vr4z9c3vahl76f2j96z1fbrcl7wwismgs4sris08inrf";
   };
 
   nativeBuildInputs = [ flex bison ];
