From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] codex: remove delafthi from maintainers
Date: Thu, 31 Dec 2026 21:20:37 +0000
Message-ID: <609962.patch.b8de8c1e759e@nixpkgs.nixlore.dev>
In-Reply-To: <609962@nixpkgs.nixlore.dev>
References: <609962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609962/commits/b8de8c1e759eaa116fabae9459ba03abb61d9a8a
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77722e95e33f6c1137cdfab8f85df40b39016d2e)

Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/co/codex/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 54d0ae97a9ee..0e5d7d2a9393 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -299,7 +299,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "codex";
     maintainers = with lib.maintainers; [
-      delafthi
       jeafleohj
       malo
     ];
