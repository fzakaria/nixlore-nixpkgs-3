From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] khal: 0.9.2 -> 0.9.5
Date: Tue, 25 Apr 2017 10:42:37 +0000
Message-ID: <25206.patch.7c8c7139dd08@nixpkgs.nixlore.dev>
In-Reply-To: <25206@nixpkgs.nixlore.dev>
References: <25206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25206/commits/7c8c7139dd08264634800810f3c5bdd68f0efc5a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index 8d7eeffad310..98dbb0cbf911 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -3,12 +3,12 @@
 with python3Packages;
 
 buildPythonApplication rec {
-  version = "0.9.2";
+  version = "0.9.5";
   name = "khal-${version}";
 
   src = fetchurl {
     url = "mirror://pypi/k/khal/khal-${version}.tar.gz";
-    sha256 = "1ryh5c7408w8gpql5s9mkxkvz1ngnds3xm43p7r96ynx8prr9swp";
+    sha256 = "0fvv0kjym9q8v20zbpr5m8ig65b8hva4p0c935qsdvgdni68jidr";
   };
 
   LC_ALL = "en_US.UTF-8";
