From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] pyusb: md5sum changed upstream?
Date: Fri, 11 Mar 2016 21:56:00 +0000
Message-ID: <13845.patch.f8225925981c@nixpkgs.nixlore.dev>
In-Reply-To: <13845@nixpkgs.nixlore.dev>
References: <13845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13845/commits/f8225925981c9aa9777aef5118da0ac2f78d4aad
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57e79d174437..7af8a4e3f831 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23529,7 +23529,7 @@ in modules // {
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/pyusb/${name}.tar.gz";
-      md5 = "5cc9c7dd77b4d12fcc22fee3b39844bc";
+      md5 = "bc12e83ff3ef1045d4306d13a9955fc1";
     };
 
     # Fix the USB backend library lookup
