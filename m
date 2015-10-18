From: "S. Nordin" <Axiomatic-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apulse: 0.1.5 -> 0.1.6
Date: Sun, 18 Oct 2015 00:50:08 +0000
Message-ID: <10446.patch.8fc076246be0@nixpkgs.nixlore.dev>
In-Reply-To: <10446@nixpkgs.nixlore.dev>
References: <10446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10446/commits/8fc076246be05c24014b66d370f7cd4786f9f1b7
X-GitHub-Login: Axiomatic-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/apulse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/apulse/default.nix b/pkgs/misc/apulse/default.nix
index fc297ca9553c..4a902b640cb5 100644
--- a/pkgs/misc/apulse/default.nix
+++ b/pkgs/misc/apulse/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "apulse-${version}";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "i-rinat";
     repo = "apulse";
     rev = "v${version}";
-    sha256 = "0b384dr415flxk3n4abfwfljlh7vvr1g9gad15zc5fgbyxsinv12";
+    sha256 = "1w0mqa8gcrvvlns3pryhmlsc0g1irdnwsawx4g34wgwrp9paqqzm";
   };
 
   buildInputs =
