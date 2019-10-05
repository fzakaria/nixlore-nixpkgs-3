From: "Joachim F" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/profiles/hardened.nix
Date: Sat, 05 Oct 2019 17:38:15 +0000
Message-ID: <70482.patch.cc34734208dd@nixpkgs.nixlore.dev>
In-Reply-To: <70482@nixpkgs.nixlore.dev>
References: <70482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70482/commits/cc34734208dd8276ed7cdd17145eeebdd1f15145
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 nixos/modules/profiles/hardened.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 2f11176e933a..f7b2f5c7fc1e 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -53,7 +53,7 @@ with lib;
     "netrom"
     "rose"
 
-    # Old filesystems
+    # Old or rare or insufficiently audited filesystems
     "adfs"
     "affs"
     "bfs"
