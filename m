From: "Aaron Janse" <gitduino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nodePackages: add fkill-clifix
Date: Fri, 09 Nov 2018 08:52:47 +0000
Message-ID: <50003.patch.fba452f55696@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003/commits/fba452f55696cd01995dd891ef545cee48c3b5d5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #49308
---
 pkgs/development/node-packages/node-packages-v10.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
index 9a5d2dc51940..b183589142ad 100644
--- a/pkgs/development/node-packages/node-packages-v10.json
+++ b/pkgs/development/node-packages/node-packages-v10.json
@@ -28,6 +28,7 @@
 , "eslint_d"
 , "emojione"
 , { "fast-cli": "1.x" }
+, "fkill-cli"
 , "forever"
 , "git-run"
 , "git-ssb"
