From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnss-sdr: deps
Date: Tue, 04 Jun 2019 21:02:26 +0000
Message-ID: <62704.patch.739fb5631e9e@nixpkgs.nixlore.dev>
In-Reply-To: <62704@nixpkgs.nixlore.dev>
References: <62704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62704/commits/739fb5631e9e4611465dba6921fae11352227be0
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnss-sdr/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/radio/gnss-sdr/default.nix b/pkgs/applications/radio/gnss-sdr/default.nix
index 8a1e074d923a..98508db9019f 100644
--- a/pkgs/applications/radio/gnss-sdr/default.nix
+++ b/pkgs/applications/radio/gnss-sdr/default.nix
@@ -4,6 +4,9 @@
 , cmake
 , glog
 , gmock
+, log4cpp
+, matio
+, pugixml
 , openssl
 , google-gflags
 , gnuradio
@@ -30,6 +33,9 @@ stdenv.mkDerivation rec {
     cmake
     glog
     gmock
+    log4cpp
+    matio
+    pugixml
     openssl.dev
     google-gflags
     gnuradio
