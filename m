From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ardour: 4.1 -> 4.2
Date: Sun, 16 Aug 2015 08:08:20 +0000
Message-ID: <9273.patch.3d37dcc9eb8f@nixpkgs.nixlore.dev>
In-Reply-To: <9273@nixpkgs.nixlore.dev>
References: <9273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9273/commits/3d37dcc9eb8f057f01927fc837e3692405139597
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ardour/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index 593ca89451ab..e47dbfb856bf 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -15,7 +15,7 @@ let
   # "git describe" when _not_ on an annotated tag(!): MAJOR.MINOR-REV-HASH.
 
   # Version to build.
-  tag = "4.1";
+  tag = "4.2";
 
 in
 
