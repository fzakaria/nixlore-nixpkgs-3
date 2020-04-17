From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cirq: enable on python 3.8
Date: Fri, 17 Apr 2020 00:09:18 +0000
Message-ID: <85415.patch.c247977f6145@nixpkgs.nixlore.dev>
In-Reply-To: <85415@nixpkgs.nixlore.dev>
References: <85415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85415/commits/c247977f61456bb8e5e8f68443eade8ed670b1b1
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
index f8e88e207c95..fb3bf3a91204 100644
--- a/pkgs/development/python-modules/cirq/default.nix
+++ b/pkgs/development/python-modules/cirq/default.nix
@@ -94,6 +94,5 @@ buildPythonPackage rec {
     homepage = "http://github.com/quantumlib/cirq";
     license = licenses.asl20;
     maintainers = with maintainers; [ drewrisinger ];
-    broken = isPy38;
   };
 }
