From: "Artem Vorotnikov" <artem@vorotnikov.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] monero: 0.14.0.2 -> 0.14.1.0
Date: Wed, 03 Jul 2019 19:50:09 +0000
Message-ID: <64263.patch.a330f351eefc@nixpkgs.nixlore.dev>
In-Reply-To: <64263@nixpkgs.nixlore.dev>
References: <64263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64263/commits/a330f351eefc0c701aeaab070afebb6252795f0b
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/monero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/monero/default.nix b/pkgs/applications/altcoins/monero/default.nix
index 94c277f63eb0..15dbeab7ef4d 100644
--- a/pkgs/applications/altcoins/monero/default.nix
+++ b/pkgs/applications/altcoins/monero/default.nix
@@ -11,12 +11,12 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name    = "monero-${version}";
-  version = "0.14.0.2";
+  version = "0.14.1.0";
 
   src = fetchgit {
     url    = "https://github.com/monero-project/monero.git";
     rev    = "v${version}";
-    sha256 = "1471iy6c8dfdqcmcwcp0m7fp9xl74dcm5hqlfdfi217abhawfs8k";
+    sha256 = "1wckn566ly98d4whlnsif6zjlpm6nwmrhmmrg0rzr9587vkx57sx";
   };
 
   nativeBuildInputs = [ cmake pkgconfig git ];
