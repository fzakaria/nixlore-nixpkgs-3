From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] electrum,electrum-dash: protobuf -> protobuf3_0
Date: Sun, 02 Oct 2016 22:08:58 +0000
Message-ID: <19178.patch.bc107f64090a@nixpkgs.nixlore.dev>
In-Reply-To: <19178@nixpkgs.nixlore.dev>
References: <19178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19178/commits/bc107f64090a93126a3ae28b7c68ad4e87ff9911
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum-dash/default.nix | 2 +-
 pkgs/applications/misc/electrum/default.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum-dash/default.nix b/pkgs/applications/misc/electrum-dash/default.nix
index 1a843661f4cd..7abeaf57b64c 100644
--- a/pkgs/applications/misc/electrum-dash/default.nix
+++ b/pkgs/applications/misc/electrum-dash/default.nix
@@ -13,7 +13,7 @@ pythonPackages.buildPythonApplication rec {
     dns
     ecdsa
     pbkdf2
-    protobuf
+    protobuf3_0
     pyasn1
     pyasn1-modules
     pycrypto
diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index d5442a2ded8b..ad7cf13f4d5e 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -30,7 +30,7 @@ pythonPackages.buildPythonApplication rec {
     ecdsa
     jsonrpclib
     pbkdf2
-    protobuf
+    protobuf3_0
     pyasn1
     pyasn1-modules
     pycrypto
