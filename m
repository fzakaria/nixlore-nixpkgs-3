From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix typo in `shadowExclude`.
Date: Fri, 07 Apr 2017 20:07:45 +0000
Message-ID: <24724.patch.20e282ff3c35@nixpkgs.nixlore.dev>
In-Reply-To: <24724@nixpkgs.nixlore.dev>
References: <24724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24724/commits/20e282ff3c359aae9e63d233c32ad66f4b5133d3
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/compton.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/compton.nix b/nixos/modules/services/x11/compton.nix
index d6b62ce6babf..d75d24830f8d 100644
--- a/nixos/modules/services/x11/compton.nix
+++ b/nixos/modules/services/x11/compton.nix
@@ -123,7 +123,7 @@ in {
         "focused = 1" 
       ];
       description = ''
-        List of condition of windows that should have no shadow.
+        List of conditions of windows that should have no shadow.
         See <literal>compton(1)</literal> man page for more examples.
       '';
     };
