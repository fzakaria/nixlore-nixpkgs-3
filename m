From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added git-run no list of npm packages.
Date: Fri, 27 Jun 2014 16:21:15 +0000
Message-ID: <3108.patch.019ca6134f32@nixpkgs.nixlore.dev>
In-Reply-To: <3108@nixpkgs.nixlore.dev>
References: <3108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3108/commits/019ca6134f325e6339c6888e801c433c1c17cd7d
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index 4d220a008290..dd2afcbfa124 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -131,4 +131,5 @@
 , "sinon"
 , "shelljs"
 , "typescript"
+, "git-run"
 ]
