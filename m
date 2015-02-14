From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add fetch-bower to node-packages.json
Date: Sat, 14 Feb 2015 00:39:20 +0000
Message-ID: <6335.patch.d7a0e703bc24@nixpkgs.nixlore.dev>
In-Reply-To: <6335@nixpkgs.nixlore.dev>
References: <6335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6335/commits/d7a0e703bc246fa6bb0b9868fd106cb370e61c91
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index 526b0b883100..f942295dff7d 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -128,6 +128,7 @@
 , "git-run"
 , "bower"
 , "bower2nix"
+, "fetch-bower"
 , "npm-check-updates"
 , "node-stringprep"
 , "ltx"
