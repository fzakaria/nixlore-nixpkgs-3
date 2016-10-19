From: "Jascha Geerds" <jascha@jgeerds.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: 0.11.5 -> 0.11.8
Date: Wed, 19 Oct 2016 13:15:31 +0000
Message-ID: <19686.patch.cf8362ffeca1@nixpkgs.nixlore.dev>
In-Reply-To: <19686@nixpkgs.nixlore.dev>
References: <19686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19686/commits/cf8362ffeca1fa028cda5e4a4f93915c51d3e14f
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fleet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/fleet/default.nix b/pkgs/servers/fleet/default.nix
index 7835fb06e88b..3e097c0ebd47 100644
--- a/pkgs/servers/fleet/default.nix
+++ b/pkgs/servers/fleet/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "fleet-${version}";
-  version = "0.11.5";
+  version = "0.11.8";
 
   src = fetchFromGitHub {
     owner = "coreos";
     repo = "fleet";
     rev = "v${version}";
-    sha256 = "0dc95dpqqc2rclbvgdqjcilrkji7lrpigdrzpwm3nbgz58vkfnz3";
+    sha256 = "13kwaa4hkiic602wnvnk13pflrxqhk2vxwpk1bn52ilwxkjyvkig";
   };
 
   buildInputs = [ go ];
