From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: 3.5.9 -> 3.5.10
Date: Thu, 17 Dec 2026 16:53:40 +0000
Message-ID: <603837.patch.8107fac65ec2@nixpkgs.nixlore.dev>
In-Reply-To: <603837@nixpkgs.nixlore.dev>
References: <603837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603837/commits/8107fac65ec2ccb95069c0b64c70f72654a991f5
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 1d6e584b2f1e..8342e6ddf31d 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -414,8 +414,8 @@ in
   # - backport every security critical fix release e.g. 3.0.y -> 3.0.y+1 but no new version, e.g. 3.1 -> 3.2
 
   openssl_3_5 = common {
-    version = "3.5.9";
-    hash = "sha256-YD9WAuLu8A13+9Qp003NWCK7MBdXobyc2yTGcPHrhZo=";
+    version = "3.5.10";
+    hash = "sha256-gJxzAi372l3HxsaQjLg41Zy7rOYcAvTmtcvws8RWygM=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
