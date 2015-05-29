From: "Benjamin Staffin" <ben@folsomlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Typo fix! s/wheezy/jessie/
Date: Fri, 29 May 2015 09:10:31 +0000
Message-ID: <8053.patch.3a2e7555d19e@nixpkgs.nixlore.dev>
In-Reply-To: <8053@nixpkgs.nixlore.dev>
References: <8053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8053/commits/3a2e7555d19e5aa11c583976cad83b3467e980de
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 22782adc9e9d..a9f9f0d184cf 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1723,7 +1723,7 @@ rec {
       name = "debian-8.0-jessie-amd64";
       fullName = "Debian 8.0 Jessie (amd64)";
       packagesList = fetchurl {
-        url = mirror://debian/dists/wheezy/main/binary-amd64/Packages.xz;
+        url = mirror://debian/dists/jessie/main/binary-amd64/Packages.xz;
         sha256 = "0hhagvybciy89wr1cy9dgdfki668dvcywgbz4w01qwivyd6dsia4";
       };
       urlPrefix = mirror://debian;
