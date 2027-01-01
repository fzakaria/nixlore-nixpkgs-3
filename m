From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elevenlabs: 2.85.0 -> 2.86.0
Date: Fri, 01 Jan 2027 03:37:19 +0000
Message-ID: <610037.patch.652f97d95efb@nixpkgs.nixlore.dev>
In-Reply-To: <610037@nixpkgs.nixlore.dev>
References: <610037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610037/commits/652f97d95efb87edff1b69c2a3da2b45da4737d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elevenlabs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index d5c223b66944..3188e253b2a9 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elevenlabs";
-  version = "2.85.0";
+  version = "2.86.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elevenlabs";
     repo = "elevenlabs-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QUaxkkEeYcgDE75EzGpR56LHI7R2ZRo1nhbedxswUvA=";
+    hash = "sha256-H72OHcp4g8VnZhIlJwcPoqeQMxKG8UiYfVpXII0xS8k=";
   };
 
   build-system = [ poetry-core ];
