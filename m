From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] pythonPackages.pyaudio: fix PyPI name
Date: Wed, 24 Apr 2019 07:34:44 +0000
Message-ID: <60147.patch.eecc9d4896a7@nixpkgs.nixlore.dev>
In-Reply-To: <60147@nixpkgs.nixlore.dev>
References: <60147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60147/commits/eecc9d4896a792be6a27633ada9a274402fbdedc
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyaudio/default.nix b/pkgs/development/python-modules/pyaudio/default.nix
index 2f788966718c..ef068e51c59d 100644
--- a/pkgs/development/python-modules/pyaudio/default.nix
+++ b/pkgs/development/python-modules/pyaudio/default.nix
@@ -6,7 +6,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "python-pyaudio";
+  pname = "PyAudio";
   version = "0.2.9";
   disabled = isPyPy;
 
