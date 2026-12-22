From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oxfmt: add anish to maintainers
Date: Tue, 22 Dec 2026 07:05:13 +0000
Message-ID: <605880.patch.0f2bf148add3@nixpkgs.nixlore.dev>
In-Reply-To: <605880@nixpkgs.nixlore.dev>
References: <605880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605880/commits/0f2bf148add31db8d1bfdc172477fd74364beaf1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ox/oxfmt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
index d44199ed95b3..be2b21987e3b 100644
--- a/pkgs/by-name/ox/oxfmt/package.nix
+++ b/pkgs/by-name/ox/oxfmt/package.nix
@@ -131,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/oxc-project/oxc/blob/${finalAttrs.src.tag}/apps/oxfmt/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      anish
       iamanaws
       natsukium
     ];
