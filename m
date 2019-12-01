From: "Ahmed Kamal" <email.ahmedkamal@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig: 5.0.1 -> 5.1.0
Date: Sun, 01 Dec 2019 11:21:13 +0000
Message-ID: <74778.patch.61ae425d4774@nixpkgs.nixlore.dev>
In-Reply-To: <74778@nixpkgs.nixlore.dev>
References: <74778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74778/commits/61ae425d4774ab1c6d76aab4b41a1cda46ae786e
X-GitHub-Login: kim0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xmrig/default.nix b/pkgs/applications/misc/xmrig/default.nix
index 037d6be22991..441cab3dd7b6 100644
--- a/pkgs/applications/misc/xmrig/default.nix
+++ b/pkgs/applications/misc/xmrig/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xmrig";
-  version = "5.0.1";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "xmrig";
     repo = "xmrig";
     rev = "v${version}";
-    sha256 = "0w6vbrp44l25jhv3kx1m0841rkv7im30581gds0qb7lhyqm0hnbg";
+    sha256 = "1lkw7xrj20ppfmv7abki9i60yjks9i7nr8ni9p6n7rilfbp4603k";
   };
 
   nativeBuildInputs = [ cmake ];
