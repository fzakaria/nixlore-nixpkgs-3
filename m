From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] update to fixed morphis revision
Date: Fri, 25 Sep 2015 10:28:51 +0000
Message-ID: <10053.patch.4ba031481983@nixpkgs.nixlore.dev>
In-Reply-To: <10053@nixpkgs.nixlore.dev>
References: <10053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10053/commits/4ba031481983a707fbd2c54eaef683cbd5f1e761
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/morphis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
index 579837f70237..6c15063710b5 100644
--- a/pkgs/applications/networking/morphis/default.nix
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -10,8 +10,8 @@ pythonPackages.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fps";
     repo = "morphis-mirror";
-    rev = "135ac9d8101d03c83a90e6b635640c3db68190c6";
-    sha256 = "15rhjx3zlxdpyc82gpkbp0dsafcf6p734q61nywj6yx68i8jsnjn";
+    rev = "f319b81bdb1f03aa30c220c759d48446d1a99009";
+    sha256 = "05ldvaqmqn7g7y4hzri94dwb4ghzrxc6b67qz8n8qp8frkskfsh6";
   };
 
   buildInputs = [ pythonPackages.pbr ];
