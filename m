From: "Scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] updated mill version
Date: Tue, 19 Jun 2018 13:47:59 +0000
Message-ID: <42240.patch.44abf52303be@nixpkgs.nixlore.dev>
In-Reply-To: <42240@nixpkgs.nixlore.dev>
References: <42240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42240/commits/44abf52303be296c1d758d23a6d0f8bd6e3274bf
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/mill/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index 10b38f7df29d..1f75357c1937 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "mill-${version}";
-  version = "0.2.2";
+  version = "0.2.3";
 
    src = fetchurl {
      url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";
-     sha256 = "15fssc1d8vdwm6hnd74zdf98mg3f8yfba19ji83vwpgv7vynwkqi";
+     sha256 = "15rrfnsrabq2gk5f33dviq1g2ydg1f61x9w5s5wgahvphwpxaik9";
   };
 
   propagatedBuildInputs = [ jre ] ;
