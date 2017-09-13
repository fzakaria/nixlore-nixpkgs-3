From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] bean-add: 2017-04-16 -> 2017-09-13
Date: Wed, 13 Sep 2017 16:35:34 +0000
Message-ID: <29319.patch.ca6cdec21e6a@nixpkgs.nixlore.dev>
In-Reply-To: <29319@nixpkgs.nixlore.dev>
References: <29319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29319/commits/ca6cdec21e6aa3a3c3b3a759f14f6c917662f5ca
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/beancount/bean-add.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/beancount/bean-add.nix b/pkgs/applications/office/beancount/bean-add.nix
index 667c159838a0..0a93efd3990d 100644
--- a/pkgs/applications/office/beancount/bean-add.nix
+++ b/pkgs/applications/office/beancount/bean-add.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub, python3Packages }:
 
 stdenv.mkDerivation rec {
-  name = "bean-add-2017-04-06";
+  name = "bean-add-2017-09-13";
 
   src = fetchFromGitHub {
     owner = "simon-v";
     repo = "bean-add";
-    rev = "67c3cd345dc370f8cd967a31549c1d0b86b07024";
-    sha256 = "0902lvwmf7k1h6gn3ilwzk20pxphbxsa3rn68jfhhfqpr6xpqf93";
+    rev = "035f07a9e48a9dd23b49a27ba9c070ee9ddc4cc7";
+    sha256 = "0lj8940bn2h8541am4x0sfqpfk5xfnyfdnf3jpajfgx6wyjm2frg";
   };
 
   propagatedBuildInputs = with python3Packages; [ python ];
