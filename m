From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: 2.7.1 -> 2.7.2
Date: Mon, 31 Aug 2015 19:07:46 +0000
Message-ID: <9581.patch.67b05451f315@nixpkgs.nixlore.dev>
In-Reply-To: <9581@nixpkgs.nixlore.dev>
References: <9581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9581/commits/67b05451f315e516ad52ab3eb93d3f4b2a897527
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/2.7.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/2.7.nix b/pkgs/development/libraries/ffmpeg/2.7.nix
index 3e4708fdf466..105239c48c9c 100644
--- a/pkgs/development/libraries/ffmpeg/2.7.nix
+++ b/pkgs/development/libraries/ffmpeg/2.7.nix
@@ -1,7 +1,7 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // rec {
-  version = "${branch}.1";
+  version = "${branch}.2";
   branch = "2.7";
-  sha256 = "087pyx1wxvniq3wgj6z80wrb7ampwwsmwndmr7lymzhm4iyvj1vy";
+  sha256 = "1wlygd0jp34dk4qagi4h9psn4yk8zgyj7zy9lrpm5332mm87bsvw";
 })
