From: "Carl" <github@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crccheck: build on every platform
Date: Sun, 20 Dec 2026 11:44:28 +0000
Message-ID: <605040.patch.028cdc357d58@nixpkgs.nixlore.dev>
In-Reply-To: <605040@nixpkgs.nixlore.dev>
References: <605040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605040/commits/028cdc357d58e35ec4b738b8270d7c08f39d65d0
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crccheck/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/crccheck/default.nix b/pkgs/development/python-modules/crccheck/default.nix
index d7fbc72b5be4..035e0b86e55a 100644
--- a/pkgs/development/python-modules/crccheck/default.nix
+++ b/pkgs/development/python-modules/crccheck/default.nix
@@ -34,6 +34,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/MartinScharrer/crccheck/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
-    platforms = lib.platforms.linux;
   };
 }
