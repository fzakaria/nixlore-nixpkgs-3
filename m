From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox-unwrapped: 162.0 -> 162.0.1
Date: Tue, 15 Dec 2026 18:57:37 +0000
Message-ID: <602908.patch.a28fcf1513ab@nixpkgs.nixlore.dev>
In-Reply-To: <602908@nixpkgs.nixlore.dev>
References: <602908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602908/commits/a28fcf1513ab4437accafdaa2ac3201c3e75a7d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/162.0.1/releasenotes/

(cherry picked from commit 6c355ced0ffee5d5fd83b6d47ba280457cd1c5d7)
---
 .../networking/browsers/firefox/packages/firefox.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
index 3408a0f179ab..39e0ac765509 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "162.0";
+  version = "162.0.1";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "e4bc89859a07531fedfd84ce627656fc37fd3ad919d4344fd6770afcfb0303e9533a6ae986f4b8b8bc6954a0ce7a326a8638bee6fb2f8e026559ac967cea4e1d";
+    sha512 = "1346b00738c3e6ec2fc21203b1b82df9855b1642923cc05ac840d3af3d5301aba6ea44e1f85fd3bb21d6bfebe723a84415e748b93a993b4302820ec2b4ab5f1a";
   };
 
   meta = {
