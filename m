From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 0.6.13 -> 0.6.15
Date: Wed, 27 Apr 2016 16:24:12 +0000
Message-ID: <15032.patch.57ef6899aa38@nixpkgs.nixlore.dev>
In-Reply-To: <15032@nixpkgs.nixlore.dev>
References: <15032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15032/commits/57ef6899aa382e0f601610fa37d5cad2a5abdbf5
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 17edad071fee..9910cef29724 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -3735,11 +3735,11 @@ let
   };
 
   terraform = buildFromGitHub {
-    rev = "v0.6.13";
+    rev = "v0.6.15";
     owner = "hashicorp";
     repo = "terraform";
     disabled = isGo14 || isGo15;
-    sha256 = "1f1xm5pyz1hxqm2k74psanirpydf71pmxixplyc2x2w68hgjzi2l";
+    sha256 = "1mf98hagb0yp40g2mbar7aw7hmpq01clnil6y9khvykrb33vy0nb";
 
     buildInputs = [ ];
   };
