From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.7.1308 -> 0.8.151
Date: Tue, 05 Sep 2017 19:59:17 +0000
Message-ID: <29032.patch.e70e5de2c700@nixpkgs.nixlore.dev>
In-Reply-To: <29032@nixpkgs.nixlore.dev>
References: <29032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29032/commits/e70e5de2c7007993ce55de7858bd9e783119a4f6
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index db4ae8045338..594bc8caf5bc 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "jackett-${version}";
-  version = "0.7.1308";
+  version = "0.8.151";
 
   src = fetchurl {
     url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.Mono.tar.gz";
-    sha256 = "07yadywizhq7j986ax5d9dbjn1s5bqw6zrlqp6l32ppc119qhjwf";
+    sha256 = "2df2b296b5b314ed035e8d370bf5708a8b5a23957353e2e1e0007ec08a2138a0";
   };
 
   buildInputs = [ makeWrapper ];
