From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python: sorl-thumbnail: 11.12 -> 12.5.0
Date: Mon, 12 Nov 2018 13:20:45 +0000
Message-ID: <50269.patch.332e22ce55f6@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/332e22ce55f6b0f61bafed884468737e3857457e
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sorl_thumbnail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sorl_thumbnail/default.nix b/pkgs/development/python-modules/sorl_thumbnail/default.nix
index a580f80f281e..bcbb43fd6c8e 100644
--- a/pkgs/development/python-modules/sorl_thumbnail/default.nix
+++ b/pkgs/development/python-modules/sorl_thumbnail/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "sorl-thumbnail";
-  version = "11.12";
+  version = "12.5.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "050b9kzbx7jvs3qwfxxshhis090hk128maasy8pi5wss6nx5kyw4";
+    sha256 = "8dfe5fda91a5047d1d35a0b9effe7b000764a01d648e15ca076f44e9c34b6dbd";
   };
 
   # Disabled due to an improper configuration error when tested against django. This looks like something broken in the test cases for sorl.
