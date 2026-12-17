From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: 1.37.4 -> 1.38.0
Date: Thu, 17 Dec 2026 14:04:21 +0000
Message-ID: <603781.patch.a6e6a89831ee@nixpkgs.nixlore.dev>
In-Reply-To: <603781@nixpkgs.nixlore.dev>
References: <603781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603781/commits/a6e6a89831eee8d8013fb13612849339bfe5b3e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubernetes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubernetes/package.nix b/pkgs/by-name/ku/kubernetes/package.nix
index 86c8ffc1bf3f..9642c8c309ac 100644
--- a/pkgs/by-name/ku/kubernetes/package.nix
+++ b/pkgs/by-name/ku/kubernetes/package.nix
@@ -23,13 +23,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubernetes";
-  version = "1.37.4";
+  version = "1.38.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0LvsFFb4hvgD55Z5LtUmYbas56nEl+LZeSMORn06lvs=";
+    hash = "sha256-6ozOr5Ml3HMrfA3YD0Qhfaxw9RvDxdB0eE2Aad3eoUo=";
   };
 
   vendorHash = null;
