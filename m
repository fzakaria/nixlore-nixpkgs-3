From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperv-daemons: passthrough license
Date: Sat, 19 Dec 2026 13:11:36 +0000
Message-ID: <604650.patch.a6e931a93432@nixpkgs.nixlore.dev>
In-Reply-To: <604650@nixpkgs.nixlore.dev>
References: <604650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604650/commits/a6e931a934323d81867aa2d32f6f9446e0de7404
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hyperv-daemons/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/hyperv-daemons/default.nix b/pkgs/os-specific/linux/hyperv-daemons/default.nix
index 4637b5cae272..5de73abd42c9 100644
--- a/pkgs/os-specific/linux/hyperv-daemons/default.nix
+++ b/pkgs/os-specific/linux/hyperv-daemons/default.nix
@@ -132,5 +132,6 @@ stdenv.mkDerivation {
     homepage = "https://kernel.org";
     maintainers = with lib.maintainers; [ peterhoeg ];
     platforms = kernel.meta.platforms;
+    license = kernel.meta.license;
   };
 }
