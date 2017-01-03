From: "spy-tech" <spy-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove trailing whitespace
Date: Tue, 03 Jan 2017 13:21:10 +0000
Message-ID: <21611.patch.998db6c0ddb5@nixpkgs.nixlore.dev>
In-Reply-To: <21611@nixpkgs.nixlore.dev>
References: <21611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21611/commits/998db6c0ddb5bed5a0448fed86f4106b1ee2f476
X-GitHub-Login: spy-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3e5a0852011..675e649dae56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1545,8 +1545,8 @@ in {
         description = "Unified tool to manage your AWS services";
         license = stdenv.lib.licenses.asl20;
         maintainers = with maintainers; [ muflax ];
-    };           
-  };          
+    };
+  };
 
   aws_shell = buildPythonPackage rec {
     name = "aws-shell-${version}";
