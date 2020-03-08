From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 20200213 -> 20200227
Date: Sun, 08 Mar 2020 22:06:39 +0000
Message-ID: <82078.patch.ab41c5bc80c5@nixpkgs.nixlore.dev>
In-Reply-To: <82078@nixpkgs.nixlore.dev>
References: <82078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82078/commits/ab41c5bc80c57202b26a7e69a25dfb6cdeec7516
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
index f88687b076e0..2944c9f52ec8 100644
--- a/pkgs/applications/radio/chirp/default.nix
+++ b/pkgs/applications/radio/chirp/default.nix
@@ -4,11 +4,11 @@
 }:
 python2.pkgs.buildPythonApplication rec {
   pname = "chirp-daily";
-  version = "20200213";
+  version = "20200227";
 
   src = fetchurl {
     url = "https://trac.chirp.danplanet.com/chirp_daily/daily-${version}/${pname}-${version}.tar.gz";
-    sha256 = "189kg3425wggib1cggcj49bk01pq3j4b8mks7najpp1rjsl5f2i1";
+    sha256 = "1my9q0xdw2nq68lh2gsd8qkjbcq60ryxd08py04nkdfs1wy6hpdp";
   };
 
   propagatedBuildInputs = with python2.pkgs; [
