From: "Mathis Antony" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.black: cleanup meta attributes
Date: Tue, 03 Apr 2018 12:46:16 +0000
Message-ID: <38386.patch.e5189a2894f0@nixpkgs.nixlore.dev>
In-Reply-To: <38386@nixpkgs.nixlore.dev>
References: <38386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38386/commits/e5189a2894f03db8b943be872c65fee2e9beec2e
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index e9e62b16c26b..f48310ceebc6 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -14,8 +14,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ attrs click ];
 
   meta = with stdenv.lib; {
-    description = "The uncompromising Python code formatter.";
-    homepage    = "https://github.com/ambv/black";
+    description = "The uncompromising Python code formatter";
+    homepage    = https://github.com/ambv/black;
     license     = licenses.mit;
     maintainers = with maintainers; [ sveitser ];
   };
