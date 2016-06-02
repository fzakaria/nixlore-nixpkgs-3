From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] goPackages.cli-go: 71f57d300dd6a780ac1856c005c4b518cfd498ec -> bebbcf6d41ebde6db3940e63426b8ebcefca23c8
Date: Thu, 02 Jun 2016 00:12:14 +0000
Message-ID: <15914.patch.ae7b65564335@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/ae7b655643359386bb4556b69e24393db44c7931
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index ccf0a4dd7c98..b10ba4804d08 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -498,10 +498,10 @@ let
   };
 
   cli-go = buildFromGitHub {
-    rev    = "71f57d300dd6a780ac1856c005c4b518cfd498ec";
+    rev    = "bebbcf6d41ebde6db3940e63426b8ebcefca23c8";
     owner  = "codegangsta";
     repo   = "cli";
-    sha256 = "1fxznirkvank5461789dm5aw5z8aqi0jvwligvz44659rfl376p3";
+    sha256 = "00i83bvbcxyahpl3mrp1sipv2kwz8yn16lya0ffqn643aly61d97";
     propagatedBuildInputs = [ yaml-v2 ];
   };
 
