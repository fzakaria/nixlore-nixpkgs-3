From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wpscan: missing indentation
Date: Fri, 23 Nov 2018 16:18:03 +0000
Message-ID: <50958.patch.ce64ccaae5d9@nixpkgs.nixlore.dev>
In-Reply-To: <50958@nixpkgs.nixlore.dev>
References: <50958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50958/commits/ce64ccaae5d9d674158686dd0e66987066a2f29f
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: nyanloutre <paul@nyanlout.re>
---
 pkgs/tools/security/wpscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/wpscan/default.nix b/pkgs/tools/security/wpscan/default.nix
index 0942830878b4..f9280753c71d 100644
--- a/pkgs/tools/security/wpscan/default.nix
+++ b/pkgs/tools/security/wpscan/default.nix
@@ -11,5 +11,5 @@ bundlerApp {
     license     = licenses.unfreeRedistributable;
     maintainers = [ maintainers.nyanloutre ];
     platforms   = platforms.unix;
-};
+  };
 }
