From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] fixup! fava: 1.6 -> 1.7
Date: Thu, 05 Apr 2018 10:24:12 +0000
Message-ID: <38456.patch.f0240366d49e@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/f0240366d49e015868c0cc146cbc781bf0b6b267
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 7640d156737d..047211110574 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -6,7 +6,6 @@ in
 buildPythonApplication rec {
   pname = "fava";
   version = "1.7";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
