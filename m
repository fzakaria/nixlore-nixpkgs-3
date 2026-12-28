From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _0xpropo: set __structuredAttrs, strictDeps
Date: Mon, 28 Dec 2026 22:57:53 +0000
Message-ID: <608702.patch.848eb71685cc@nixpkgs.nixlore.dev>
In-Reply-To: <608702@nixpkgs.nixlore.dev>
References: <608702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608702/commits/848eb71685cc49c8179eeb47356078d699d96f53
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_0/_0xpropo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/_0/_0xpropo/package.nix b/pkgs/by-name/_0/_0xpropo/package.nix
index 87a6881c6daa..47645665cc54 100644
--- a/pkgs/by-name/_0/_0xpropo/package.nix
+++ b/pkgs/by-name/_0/_0xpropo/package.nix
@@ -8,6 +8,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "0xpropo";
   version = "1.100";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "webfont"
