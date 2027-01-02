From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable: 1.17.1-unstable-2026-12-30 -> 1.17.1-unstable-2026-12-31
Date: Sat, 02 Jan 2027 03:47:51 +0000
Message-ID: <610420.patch.923266864c7f@nixpkgs.nixlore.dev>
In-Reply-To: <610420@nixpkgs.nixlore.dev>
References: <610420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610420/commits/923266864c7fc564ae6ad52d7d246b2e9a16da36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index efb797ee2f0b..a5a7db666237 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -12,14 +12,14 @@ in
 renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
-    version = "1.17.1-unstable-2026-12-30";
+    version = "1.17.1-unstable-2026-12-31";
     pos = __curPos;
 
     src = fetchFromGitHub {
       owner = "renode";
       repo = "renode";
-      rev = "a6cc48f347f50293420d59c5b594096e0afca485";
-      hash = "sha256-7CkE3uAWN0XdnNF4ZfpqqIV3LWd9mW0wMQIz2wqGg+g=";
+      rev = "b27d4a8d65f03ef24e5f2f00e4aae01f982667e6";
+      hash = "sha256-dq6NtFbbJqOkEhh4EswOzsza1jCU4HNTQ1AKbxOZaMc=";
       fetchSubmodules = true;
     };
 
