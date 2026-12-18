From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-place-names: 0-unstable-2026-11-03 -> 0-unstable-2026-12-10
Date: Fri, 18 Dec 2026 06:00:58 +0000
Message-ID: <604073.patch.d3f7877ff89d@nixpkgs.nixlore.dev>
In-Reply-To: <604073@nixpkgs.nixlore.dev>
References: <604073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604073/commits/d3f7877ff89d4b580523bae66ea4a7668dd85d53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-place-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
index 9cf90ba0d072..4352a239ae9d 100644
--- a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-place-names";
-  version = "0-unstable-2026-11-03";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-place-names";
-    rev = "7e2b4422837846ea2e78d1a34856d95001d5941a";
-    hash = "sha256-kS5FAiDUKTF9Vxu/rWiRxntKzMU83IL70qP3R427PDc=";
+    rev = "e2383cdb232f5624db02be8f445f4f63f95ecc43";
+    hash = "sha256-PZGQgO3Mnq0bQxDuss+2GqTl+AS8BU35GAbr5mA1xhU=";
   };
 
   installPhase = ''
