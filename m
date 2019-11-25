From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doas: 6.0 -> 6.6
Date: Mon, 25 Nov 2019 18:52:00 +0000
Message-ID: <74184.patch.6f76b94ef197@nixpkgs.nixlore.dev>
In-Reply-To: <74184@nixpkgs.nixlore.dev>
References: <74184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74184/commits/6f76b94ef1971050df368d94796ffb36e567a63e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/doas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
index ce8b5825647c..e2be1e4d0f97 100644
--- a/pkgs/tools/security/doas/default.nix
+++ b/pkgs/tools/security/doas/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   pname = "doas";
 
-  version = "6.0";
+  version = "6.6";
 
   src = fetchFromGitHub {
     owner = "Duncaen";
     repo = "OpenDoas";
     rev = "v${version}";
-    sha256 = "1j50l3jvbgvg8vmp1nx6vrjxkbj5bvfh3m01bymzfn25lkwwhz1x";
+    sha256 = "1l563z8dcgc6wcjf03lk4ddqv3g2kvizqdcvkdkpxkgqq9nv9gkb";
   };
 
   # otherwise confuses ./configure
