From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsigrok-sipeed: 0.6.0-unstable-2025-12-17 -> 0.6.0-unstable-2026-10-27
Date: Mon, 14 Dec 2026 22:41:34 +0000
Message-ID: <602529.patch.ba48af1a8d58@nixpkgs.nixlore.dev>
In-Reply-To: <602529@nixpkgs.nixlore.dev>
References: <602529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602529/commits/ba48af1a8d588f6bee507f049f1fcdec0a286816
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigrok-sipeed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsigrok-sipeed/package.nix b/pkgs/by-name/li/libsigrok-sipeed/package.nix
index 64b58fe6f565..aa2805f1b361 100644
--- a/pkgs/by-name/li/libsigrok-sipeed/package.nix
+++ b/pkgs/by-name/li/libsigrok-sipeed/package.nix
@@ -23,14 +23,14 @@
 #To future maintainers this package should be deprecated and or removed when https://github.com/sigrokproject/libsigrok/pull/275 gets merged
 stdenv.mkDerivation {
   pname = "libsigrok-sipeed";
-  version = "0.6.0-unstable-2025-12-17";
+  version = "0.6.0-unstable-2026-10-27";
 
   #Use sipeed fork since it seems to be more up to date and supports my device
   src = fetchFromGitHub {
     owner = "sipeed";
     repo = "libsigrok";
-    rev = "0ce0720421b6bcc8e65a0c94c5b2883cbfe22d7e";
-    hash = "sha256-4aqX+OX4bBsvvb7b1XHKqG6u1Ek3floXDfjr27usZwo=";
+    rev = "bf6b346e597d112f48102fe6a7b2318c6d7b49e2";
+    hash = "sha256-j0J0A9+aE1S2P02Ly50wIcvf6dZKkfhrMz7GX3gtkZ0=";
   };
 
   enableParallelBuilding = true;
