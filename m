From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rpcs3: add iedame to maintainers
Date: Fri, 01 Jan 2027 01:09:51 +0000
Message-ID: <610010.patch.159efec04294@nixpkgs.nixlore.dev>
In-Reply-To: <610010@nixpkgs.nixlore.dev>
References: <610010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610010/commits/159efec042946861d3fb9a17004a308e3f72a9cb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/rp/rpcs3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 7209747ac551..bfa2734e32b6 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -216,6 +216,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PS3 emulator/debugger";
     homepage = "https://rpcs3.net/";
     maintainers = with lib.maintainers; [
+      iedame
       ilian
     ];
     license = [
