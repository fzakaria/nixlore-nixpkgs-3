From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plume: 0.4.0-alpha-4 -> 0.5.0
Date: Thu, 02 Apr 2020 08:26:17 +0000
Message-ID: <84088.patch.85a70c138d34@nixpkgs.nixlore.dev>
In-Reply-To: <84088@nixpkgs.nixlore.dev>
References: <84088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84088/commits/85a70c138d34193290a536fd3032a49dc8a17059
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/plume/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plume/default.nix b/pkgs/servers/plume/default.nix
index fba9b6efc0c2..6ea8551c52e0 100644
--- a/pkgs/servers/plume/default.nix
+++ b/pkgs/servers/plume/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "plume";
-  version = "0.4.0-alpha-4";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "plume-org";
     repo = "plume";
     rev = version;
-    sha256 = "0ccf7ihpjg261r0znwaasrzakw3jwh5kw202px241bd2vqlf9cv5";
+    sha256 = "0bhl7r8ri0wd8q7vblxlfn3lj7v78qcw2cn9nwad78jsa8y3xyl5";
   };
 
-  cargoSha256 = "1xdnmcvga048av7xfvvgd646q958kl1cw2a7i4m85gjvqq2mp96g";
+  cargoSha256 = "1cihgxsgchx8ihlmnzf62jd8wy4sf9vfmvijxz7fgh8wagnx7h6q";
 
   meta = with stdenv.lib; {
     description = "Serverless Information Tracker";
