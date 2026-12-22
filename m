From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-blackbox-exporter: 0.29.1 -> 0.30.0
Date: Tue, 22 Dec 2026 08:50:09 +0000
Message-ID: <605922.patch.f7f0a19b5f9b@nixpkgs.nixlore.dev>
In-Reply-To: <605922@nixpkgs.nixlore.dev>
References: <605922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605922/commits/f7f0a19b5f9ba8de81614d7b3940ec8f00c4c626
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222085009.SDN1GVCKIs97kPTe1xye7yXKEBTTfl71AhTuVHqAw6g@z>

(cherry picked from commit 9250ed0242cfe0044258bea0b422b6427282931d)
---
 pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
index 9ce1401a5885..a490079a4a98 100644
--- a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule rec {
   pname = "blackbox_exporter";
-  version = "0.29.1";
+  version = "0.30.0";
   rev = "v${version}";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "prometheus";
     repo = "blackbox_exporter";
-    sha256 = "sha256-LbS7lL6GLZuHDtYZspdeIJp/xuZb/RCHpVOyPpb43s4=";
+    sha256 = "sha256-csnbOoetuBWgG59wAHuEhEdOvUluPsMaNKABf0vlA3I=";
   };
 
-  vendorHash = "sha256-R0VbqZ13T+tpH9dRpMoYW7aRg08casYIZeNDdBZvoyc=";
+  vendorHash = "sha256-o1jii1wblOZqB6OW7ygsBGc8wy0QFzZv19wS4Sehgk0=";
 
   # dns-lookup is performed for the tests
   doCheck = false;
