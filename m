From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] fixup! pythonPackages.uritemplate: 0.6 -> 3.0.0
Date: Thu, 05 Apr 2018 10:24:20 +0000
Message-ID: <38456.patch.956b31a8a547@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/956b31a8a547042748f5140b674e37b282755439
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7562d48dcd1..7a644eb97f3b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16706,7 +16706,7 @@ in {
     pname = "uritemplate";
     version = "3.0.0";
 
-    src = pkgs.fetchPypi {
+    src = fetchPypi {
       inherit pname version;
       sha256 = "0781gm9g34wa0asc19dx81ng0nqq07igzv3bbvdqmz13pv7469n0";
     };
