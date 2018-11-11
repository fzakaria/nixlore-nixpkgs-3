From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gym: remove dot in meta.description
Date: Sun, 11 Nov 2018 04:15:27 +0000
Message-ID: <50221.patch.269b100180bb@nixpkgs.nixlore.dev>
In-Reply-To: <50221@nixpkgs.nixlore.dev>
References: <50221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50221/commits/269b100180bb8ddec87caff2e3adfcd61649f9b1
X-GitHub-Login: hyphon81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gym/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
index c8ad91070043..61b74ad69285 100644
--- a/pkgs/development/python-modules/gym/default.nix
+++ b/pkgs/development/python-modules/gym/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "A toolkit by OpenAI for developing and comparing your reinforcement learning agents.";
+    description = "A toolkit by OpenAI for developing and comparing your reinforcement learning agents";
     homepage = https://gym.openai.com/;
     license = licenses.mit;
     maintainers = with maintainers; [ hyphon81 ];
