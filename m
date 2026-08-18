From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-tmff2: 0.83-unstable-2026-08-09 -> 0.83-unstable-2026-12-22
Date: Tue, 18 Aug 2026 22:17:29 +0000
Message-ID: <554088.patch.db6657d41c7d@nixpkgs.nixlore.dev>
In-Reply-To: <554088@nixpkgs.nixlore.dev>
References: <554088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554088/commits/db6657d41c7df66811e8657cfcac15cae891f900
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-tmff2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-tmff2/default.nix b/pkgs/os-specific/linux/hid-tmff2/default.nix
index 1903fb900036..0fb1c6240ac9 100644
--- a/pkgs/os-specific/linux/hid-tmff2/default.nix
+++ b/pkgs/os-specific/linux/hid-tmff2/default.nix
@@ -9,13 +9,13 @@
 stdenv.mkDerivation {
   pname = "hid-tmff2";
   # https://github.com/Kimplul/hid-tmff2/blob/ca168637fbfb085ebc9ade0c47fa0653dac5d25b/dkms/dkms-install.sh#L12
-  version = "0.83-unstable-2026-08-09";
+  version = "0.83-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "Kimplul";
     repo = "hid-tmff2";
-    rev = "c5b9b79d4e61b77e0827e81dd676420b3c366743";
-    hash = "sha256-Su4Qr3z28luv+uxvCAfMVtTXVxJUuAj7K0b5F3OTmfs=";
+    rev = "431d0b63e2b7bbd51251f07a5a65adb67b980564";
+    hash = "sha256-CY1Bc/azJtb1GnkgDNI0NXSugEb1RSCn5vIHMnzEC4c=";
     # For hid-tminit. Source: https://github.com/scarburato/hid-tminit
     fetchSubmodules = true;
   };
