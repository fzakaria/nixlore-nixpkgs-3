From: "Jasper Woudenberg" <mail@jasperwoudenberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-10_x: 10.9.0 -> 10.11.0
Date: Fri, 21 Sep 2018 09:13:33 +0000
Message-ID: <47107.patch.71f206de83b5@nixpkgs.nixlore.dev>
In-Reply-To: <47107@nixpkgs.nixlore.dev>
References: <47107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47107/commits/71f206de83b542c6a2c4663b7baa9d63d9b106a7
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v10.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v10.nix b/pkgs/development/web/nodejs/v10.nix
index ee88b2313662..784c59c7c1e1 100644
--- a/pkgs/development/web/nodejs/v10.nix
+++ b/pkgs/development/web/nodejs/v10.nix
@@ -5,6 +5,6 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "10.9.0";
-    sha256 = "00hdachbmcf9pyd1iksprsi5mddwp6z59mb3lr81z8ynfbmzhzni";
+    version = "10.11.0";
+    sha256 = "16wfgwnb2yd6y608svj2fizdq3sid44m0wqn4swkvclxb71444mr";
   }
