From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add Merded
Date: Thu, 26 Nov 2026 14:40:29 +0000
Message-ID: <593662.patch.10c930fc3458@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/10c930fc3458856951409c8717a099753f0f8f34
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a1a668673ba9..88c3cf9087f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19402,6 +19402,14 @@
     github = "Mephistophiles";
     githubId = 4850908;
   };
+  Merded = {
+    name = "Sergey";
+    github = "Merded";
+    githubId = 41290484;
+    email = "merdedok@gmail.com";
+    matrix = "@merededdo:matrix.org";
+    keys = [ { fingerprint = "86F3 EBA7 B264 E805 9E42  8B52 8C44 1853 4EC1 2580"; } ];
+  };
   Merikei = {
     name = "Merikei";
     github = "Merikei";
