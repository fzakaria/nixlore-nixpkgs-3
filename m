From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] flask-cors: 2.1.2 -> 3.0.2
Date: Fri, 01 Sep 2017 16:39:52 +0000
Message-ID: <28858.patch.9d497941f208@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/9d497941f20853fdd655dec7cf4aff0bf4be77cd
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 146fb6669bf5..4c6527284ea8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9705,11 +9705,11 @@ in {
 
   flask-cors = buildPythonPackage rec {
     name = "Flask-Cors-${version}";
-    version = "2.1.2";
+    version = "3.0.2";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/F/Flask-Cors/${name}.tar.gz";
-      sha256 = "0fd618a4f88ykqx4x55viz47cm9rl214q1b45a0b4mz5vhxffqpj";
+      sha256 = "1mnsyyqn8akin2vz98b9fbv63hcvwmfkaapsglw5jizdkmaz628a";
     };
 
     buildInputs = with self; [ nose ];
