From: "cw" <789@webuhu.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifiStable: 5.10.23 -> 5.10.25
Date: Tue, 30 Jul 2019 12:01:25 +0000
Message-ID: <65601.patch.eacb23039292@nixpkgs.nixlore.dev>
In-Reply-To: <65601@nixpkgs.nixlore.dev>
References: <65601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65601/commits/eacb23039292c17eb81163dd192519ccd761d594
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index bad068245f3d..76c4bfc428e4 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -49,8 +49,8 @@ in rec {
   };
 
   unifiStable = generic {
-    version = "5.10.23";
-    sha256  = "0ak8crx3anxsx4r3b9k0rihgafkgsxj7f64z48nrk1l8m7f0wwxg";
+    version = "5.10.25";
+    sha256  = "1v03r7qd09s6lz37wwlsrqiy1jcwxnvj1q87jwpmhdipjprcjfdx";
   };
 
   unifiTesting = generic {
