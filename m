From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oxfmt: add anish to maintainers
Date: Tue, 22 Dec 2026 07:05:13 +0000
Message-ID: <605880.patch.9742a67c609b@nixpkgs.nixlore.dev>
In-Reply-To: <605880@nixpkgs.nixlore.dev>
References: <605880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605880/commits/9742a67c609b47c750c22e589aa444a5e6220eb9
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ox/oxfmt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
index d44199ed95b3..fd01bc5291ff 100644
--- a/pkgs/by-name/ox/oxfmt/package.nix
+++ b/pkgs/by-name/ox/oxfmt/package.nix
@@ -133,6 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       iamanaws
       natsukium
+      anish
     ];
     mainProgram = "oxfmt";
     inherit (nodejs-slim_24.meta) platforms;
