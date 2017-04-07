From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix `fadeExclude` description.
Date: Fri, 07 Apr 2017 20:07:44 +0000
Message-ID: <24724.patch.3360a223aeb3@nixpkgs.nixlore.dev>
In-Reply-To: <24724@nixpkgs.nixlore.dev>
References: <24724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24724/commits/3360a223aeb31bd0f0f30cb524be749a0cd2095e
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/compton.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/compton.nix b/nixos/modules/services/x11/compton.nix
index d1f7f164e641..d6b62ce6babf 100644
--- a/nixos/modules/services/x11/compton.nix
+++ b/nixos/modules/services/x11/compton.nix
@@ -83,7 +83,7 @@ in {
         "focused = 1" 
       ];
       description = ''
-        List of condition of windows that should have no shadow.
+        List of conditions of windows that should not be faded.
         See <literal>compton(1)</literal> man page for more examples.
       '';
     };
