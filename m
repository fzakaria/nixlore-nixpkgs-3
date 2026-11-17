From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngt: 2.8.1 -> 2.9.3
Date: Tue, 17 Nov 2026 08:16:35 +0000
Message-ID: <589385.patch.dae758586286@nixpkgs.nixlore.dev>
In-Reply-To: <589385@nixpkgs.nixlore.dev>
References: <589385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589385/commits/dae75858628615f8f91bf7777482879ab3433abb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngt/package.nix b/pkgs/by-name/ng/ngt/package.nix
index 5fe67345df7a..ad13adc5af71 100644
--- a/pkgs/by-name/ng/ngt/package.nix
+++ b/pkgs/by-name/ng/ngt/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "NGT";
-  version = "2.8.1";
+  version = "2.9.3";
 
   src = fetchFromGitHub {
     owner = "NGT-labs";
     repo = "NGT";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-yVxiVLk4LvvLfNmUrRl47obNR1iS1JHeq1biqWY+nj4=";
+    sha256 = "sha256-9iOhMxQVTwLxyIvIPH2yLmWZFipPIWkJUTzBHro2rSw=";
   };
 
   nativeBuildInputs = [ cmake ];
