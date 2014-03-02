From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] spark: Remove unneeded whitespace.
Date: Sun, 02 Mar 2014 12:19:21 +0000
Message-ID: <1867.patch.7d561c5ba962@nixpkgs.nixlore.dev>
In-Reply-To: <1867@nixpkgs.nixlore.dev>
References: <1867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1867/commits/7d561c5ba9627fc705ac9da893d9928d46d709f1
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/applications/networking/cluster/spark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index 18aae784cbc7..34c3af161261 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
 
   phases = "unpackPhase installPhase";
 
-  meta    = {
+  meta = {
     description = "Spark cluster computing";
     homepage    = "http://spark.incubator.apache.org";
     platforms   = stdenv.lib.platforms.all;
