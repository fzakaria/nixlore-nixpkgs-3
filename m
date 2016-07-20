From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] goPackages: Fix syntax error
Date: Wed, 20 Jul 2016 18:53:33 +0000
Message-ID: <17128.patch.64ad7dc3f883@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/64ad7dc3f883a2d226275582fc6b6de1de2d1aab
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 16824e0bcb02..72bafd78f69e 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -4262,6 +4262,7 @@ let
     repo = "gohai";
     sha256 = "0dvrv7skc0k8zd83gbwml8c02wjwldhxhhgzmwdfvvaqc00qz2c0";
     propagatedBuildInputs = [ seelog gopsutil ];
+  };
 
   go-gelf = buildFromGitHub rec {
     rev = "4bc6123df0946a1c23fd54e0c1d0ed68b44fd99f";
