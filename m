From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] cc @mmilata:Correcting typos
Date: Fri, 14 Feb 2020 13:11:18 +0000
Message-ID: <80113.patch.589e2938cdd7@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/589e2938cdd74b1852ace239e616bc79da8709c4
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Martin Milata <martin@martinmilata.cz>
---
 nixos/modules/services/networking/StevenBlack-hosts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
index 540b8bddac19..f2623c56ab18 100644
--- a/nixos/modules/services/networking/StevenBlack-hosts.nix
+++ b/nixos/modules/services/networking/StevenBlack-hosts.nix
@@ -8,7 +8,7 @@ with lib;
         Flags to passs while building the hosts file.
         Note that compress and skipstatichosts are passed by default.
         See also <link xlink:href="https://github.com/StevenBlack/hosts#command-line-options>here</link> for details.
-        Note that options thet modify directly the hosts file or he global DNS cache will error out as the hosts file is first built in the standard nix sandbox.
+        Note that options thet modify directly the hosts file or the global DNS cache will error out as the hosts file is first built in the standard nix sandbox.
       '';
       default = {};
       #TODO: cli setting type
@@ -18,7 +18,7 @@ with lib;
       
     };
     whitelist = mkOption {
-      description = " List of hosts to allow";
+      description = "List of hosts to allow";
       default = "";
       type = types.lines;
 
@@ -41,4 +41,4 @@ with lib;
         })
       ;
     };
-}
\ No newline at end of file
+}
