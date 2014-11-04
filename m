From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sympy: version bump
Date: Tue, 04 Nov 2014 19:21:35 +0000
Message-ID: <4835.patch.891c8c96b3dc@nixpkgs.nixlore.dev>
In-Reply-To: <4835@nixpkgs.nixlore.dev>
References: <4835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4835/commits/891c8c96b3dcdf68376a69c89c28a4b456a3cfa1
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1e3fb2860e4..466846e2157b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8285,12 +8285,12 @@ let
   };
 
   sympy = buildPythonPackage rec {
-    name = "sympy-0.7.4";
+    name = "sympy-0.7.5";
     disabled = isPy34;  # some tests fail
 
     src = pkgs.fetchurl {
       url    = "https://github.com/sympy/sympy/releases/download/${name}/${name}.tar.gz";
-      sha256 = "0h1b9mx0snyyybj1x1ga69qssgjzkkgx2rw6nddjhyz1fknf8ywh";
+      sha256 = "19nlsm6zyxd4d237sl39mhn0fm18sp23vnl7b7xnj4grp9471y9f";
     };
 
     preCheck = ''
