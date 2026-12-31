From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] renode-unstable: 1.17.1-unstable-2026-12-23 -> 1.17.1-unstable-2026-12-30
Date: Thu, 31 Dec 2026 19:51:24 +0000
Message-ID: <609932.patch.6ae6c1c9be49@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/6ae6c1c9be498825ba9194497c45be66f631d241
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/renode/renode/compare/55dd4736f080954593529ba3205814b7055b65dd...a6cc48f347f50293420d59c5b594096e0afca485

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index bf4825732b85..efb797ee2f0b 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -12,14 +12,14 @@ in
 renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
-    version = "1.17.1-unstable-2026-12-23";
+    version = "1.17.1-unstable-2026-12-30";
     pos = __curPos;
 
     src = fetchFromGitHub {
       owner = "renode";
       repo = "renode";
-      rev = "55dd4736f080954593529ba3205814b7055b65dd";
-      hash = "sha256-P+9MagmA86GTiMJFSoQa50Dp2Oz4jRaQRcmFfaHsdTA=";
+      rev = "a6cc48f347f50293420d59c5b594096e0afca485";
+      hash = "sha256-7CkE3uAWN0XdnNF4ZfpqqIV3LWd9mW0wMQIz2wqGg+g=";
       fetchSubmodules = true;
     };
 
