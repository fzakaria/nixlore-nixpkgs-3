From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-faster-whisper: 3.9.1 -> 3.13.0
Date: Sun, 13 Dec 2026 08:24:26 +0000
Message-ID: <601741.patch.b4886b592944@nixpkgs.nixlore.dev>
In-Reply-To: <601741@nixpkgs.nixlore.dev>
References: <601741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601741/commits/b4886b5929440b4442c90fbad1da9aaddcee63c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-faster-whisper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index ab715f6c1b90..b493974d765c 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-faster-whisper";
-  version = "3.9.1";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-faster-whisper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cNfMNyt+q9vBVuto+a/DCJwV+GH3QOLVEw2MUSRlNX4=";
+    hash = "sha256-kJ7c64mX3EXanVA5NqXpqKcKT8pF0HvZwszlDMqFgb8=";
   };
 
   build-system = with python3Packages; [
