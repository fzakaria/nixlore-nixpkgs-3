From: "Aaron Janse" <gitduino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages: add fkill-cli
Date: Sat, 27 Oct 2018 20:21:57 +0000
Message-ID: <49308.patch.8352156d77f7@nixpkgs.nixlore.dev>
In-Reply-To: <49308@nixpkgs.nixlore.dev>
References: <49308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49308/commits/8352156d77f73de65ae0b6a5cd6638fc62936ca2
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages-v8.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index f297614ec38f..6b5163043a51 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -28,6 +28,7 @@
 , "emojione"
 , { "fast-cli": "1.x" }
 , "fetch-bower"
+, "fkill-cli"
 , "forever"
 , "git-run"
 , "git-ssb"
