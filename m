From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: 1.1.0 -> 1.2.0
Date: Fri, 26 Jul 2019 10:56:37 +0000
Message-ID: <65413.patch.2ce175a00415@nixpkgs.nixlore.dev>
In-Reply-To: <65413@nixpkgs.nixlore.dev>
References: <65413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65413/commits/2ce175a00415d4b87bb90be3a78bdeeff606d551
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 41357f665507..483fe7ac3605 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -23,11 +23,11 @@ let
 
 in buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0bmcpk3b6hlix2dzkwzlqy97ypljipr4bw8rnxm8rlihpd6scrjq";
+    sha256 = "0jm7wj79ibwzd8v74jci8c0bvvwmzmyc0s6rs9h7gyn1amlfkzsi";
   };
 
   patches = [
