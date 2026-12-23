From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.victron-mqtt: 2026.12.7 -> 2026.12.11
Date: Wed, 23 Dec 2026 18:46:15 +0000
Message-ID: <606574.patch.f9ac01d23805@nixpkgs.nixlore.dev>
In-Reply-To: <606574@nixpkgs.nixlore.dev>
References: <606574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606574/commits/f9ac01d2380529fd834e713b7ba4d1b6007d4cbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/victron-mqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-mqtt/default.nix b/pkgs/development/python-modules/victron-mqtt/default.nix
index 5009cbea92a1..1ab0e33ec6f3 100644
--- a/pkgs/development/python-modules/victron-mqtt/default.nix
+++ b/pkgs/development/python-modules/victron-mqtt/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "victron-mqtt";
-  version = "2026.12.7";
+  version = "2026.12.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomer-w";
     repo = "victron_mqtt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sMMusB0T9F0foUDjy6Wkevhv5+8lYYDl4fSFjkDa9iw=";
+    hash = "sha256-uK7ka2AKvWR85h8+z3HthfcEweCbJtYk6noN65oHvD0=";
   };
 
   build-system = [
