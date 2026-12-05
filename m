From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/68] rPackages.opentimsr: fix build
Date: Sat, 05 Dec 2026 20:29:07 +0000
Message-ID: <598093.patch.7693bd3a8cd5@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/7693bd3a8cd5345ec7fce08a3af61fc1037f995d
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202907.rH5A4Oi1S3sC-fjPKYJqd_fkvs_cAMWbQyPBfsaHW9s@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5cf2288b211b..7c187642364b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1763,6 +1763,7 @@ let
     odbc = [ pkgs.unixodbc ];
     oligo = [ pkgs.zlib ];
     openssl = [ pkgs.openssl ];
+    opentimsr = [ pkgs.zstd ];
     otelsdk = with pkgs; [
       curl
       protobuf
