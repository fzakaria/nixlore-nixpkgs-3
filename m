From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox-unwrapped: 162.0.1 -> 162.0.2
Date: Mon, 21 Dec 2026 19:20:36 +0000
Message-ID: <605661.patch.c563e4310799@nixpkgs.nixlore.dev>
In-Reply-To: <605661@nixpkgs.nixlore.dev>
References: <605661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605661/commits/c563e43107998f4c32729df6f6ca62c7c23ebd1a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/162.0.2/releasenotes/

(cherry picked from commit 5a0c7bd6336fc30ad4da0005f2e3db7ad10929c3)
---
 .../networking/browsers/firefox/packages/firefox.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
index 56f8da48e12f..f3e47cb03ca1 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "162.0.1";
+  version = "162.0.2";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "1346b00738c3e6ec2fc21203b1b82df9855b1642923cc05ac840d3af3d5301aba6ea44e1f85fd3bb21d6bfebe723a84415e748b93a993b4302820ec2b4ab5f1a";
+    sha512 = "312432a0453baa759c94f2470a2b3010a87e3b6ade026dc24eb3488b0872c233308c12c9a65ea04776f89393531259e90de2fa153fdf8146a295a625db8e8bb7";
   };
 
   meta = {
