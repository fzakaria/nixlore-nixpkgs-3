From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plume: 0.5.0 -> 0.6.0
Date: Thu, 02 Apr 2020 08:26:18 +0000
Message-ID: <84088.patch.c83ae693d536@nixpkgs.nixlore.dev>
In-Reply-To: <84088@nixpkgs.nixlore.dev>
References: <84088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84088/commits/c83ae693d53652a9807f059db2593601410229e4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/plume/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plume/default.nix b/pkgs/servers/plume/default.nix
index 6ea8551c52e0..76ea2e3b3e23 100644
--- a/pkgs/servers/plume/default.nix
+++ b/pkgs/servers/plume/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "plume";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "plume-org";
     repo = "plume";
     rev = version;
-    sha256 = "0bhl7r8ri0wd8q7vblxlfn3lj7v78qcw2cn9nwad78jsa8y3xyl5";
+    sha256 = "06y87h07q4ck7f5j1l9lybylr1y1vsrq7ffv8scnqgvqadw68qns";
   };
 
-  cargoSha256 = "1cihgxsgchx8ihlmnzf62jd8wy4sf9vfmvijxz7fgh8wagnx7h6q";
+  cargoSha256 = "14x7g93difzwp68phf5p4h5df12xn5cxaspf4j613n3v7s11fb8j";
 
   meta = with stdenv.lib; {
     description = "Serverless Information Tracker";
