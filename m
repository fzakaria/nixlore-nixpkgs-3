From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.sclack: Remove trailing whitespace
Date: Thu, 07 Nov 2019 19:23:00 +0000
Message-ID: <72994.patch.cb17c17dd3c4@nixpkgs.nixlore.dev>
In-Reply-To: <72994@nixpkgs.nixlore.dev>
References: <72994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72994/commits/cb17c17dd3c418c2ba4cc84afc384fed9d651d8a
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sclack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sclack/default.nix b/pkgs/development/python-modules/sclack/default.nix
index fd0bdf30b701..462673f9bcee 100644
--- a/pkgs/development/python-modules/sclack/default.nix
+++ b/pkgs/development/python-modules/sclack/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage rec {
     # make the relative path for config.json absolute
     substituteInPlace app.py --replace "'./config.json'" "'$out/share/config.json'"
     cp config.json $out/share/
-    
+
     install -m755 app.py $out/bin/sclack
   '';
 
