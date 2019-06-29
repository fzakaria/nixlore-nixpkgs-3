From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! plemora: init at 1.0.0
Date: Sat, 29 Jun 2019 19:36:25 +0000
Message-ID: <63930.patch.f5e0be7cfde8@nixpkgs.nixlore.dev>
In-Reply-To: <63930@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930/commits/f5e0be7cfde82c0a0d92b5e53c7191133a6b5f1b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plemora/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/plemora/default.nix b/pkgs/servers/web-apps/plemora/default.nix
index 7db7d0b427ed..6abe9b5aa59d 100644
--- a/pkgs/servers/web-apps/plemora/default.nix
+++ b/pkgs/servers/web-apps/plemora/default.nix
@@ -7,7 +7,7 @@
 , ... }:
 
 buildMix rec {
-  name    = "plemora";
+  name    = "pleroma";
   version = "1.0.0";
 
   src = fetchgit {
