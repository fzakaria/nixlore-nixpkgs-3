From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/ccache: adopt
Date: Wed, 25 Nov 2026 05:03:55 +0000
Message-ID: <592824.patch.1abe4c8e08a7@nixpkgs.nixlore.dev>
In-Reply-To: <592824@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824/commits/1abe4c8e08a788d16755850139451d90b41928b1
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ccache.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
index 84efb804f424..5f44ebd83d73 100644
--- a/nixos/modules/programs/ccache.nix
+++ b/nixos/modules/programs/ccache.nix
@@ -208,4 +208,6 @@ in
       ];
     })
   ];
+
+  meta.maintainers = with lib.maintainers; [ rhendric ];
 }
