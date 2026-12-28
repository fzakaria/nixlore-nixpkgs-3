From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-phoenix: 2.0.101989 -> 2.0.102204
Date: Mon, 28 Dec 2026 12:53:09 +0000
Message-ID: <608464.patch.17c4d3955af2@nixpkgs.nixlore.dev>
In-Reply-To: <608464@nixpkgs.nixlore.dev>
References: <608464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608464/commits/17c4d3955af252e144906cefe495d79753e4819b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord-phoenix/sources.json | 48 ++++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/di/discord-phoenix/sources.json b/pkgs/by-name/di/discord-phoenix/sources.json
index 4a3f2e614dc6..ff86cf5c748d 100644
--- a/pkgs/by-name/di/discord-phoenix/sources.json
+++ b/pkgs/by-name/di/discord-phoenix/sources.json
@@ -1,21 +1,21 @@
 {
   "canary": {
     "aarch64-darwin": {
-      "version": "2.0.102033",
-      "url": "https://canary.dl2.discordapp.net/distro/phoenix/canary/osx/arm64/2.0.102033/full.distro",
-      "hash": "sha256:7eda670e9a93d9d7b269583380f9cc84a84780bc2254d469e57e2bcac2e4a8ca"
+      "version": "2.0.102259",
+      "url": "https://canary.dl2.discordapp.net/distro/phoenix/canary/osx/arm64/2.0.102259/full.distro",
+      "hash": "sha256:b04d9a057ec703d30a985e12500b21868cbfb81c68e270418859fa677364a1fa"
     },
     "x86_64-linux": {
-      "version": "2.0.102033",
-      "url": "https://canary.dl2.discordapp.net/distro/phoenix/canary/linux/x64/2.0.102033/full.distro",
-      "hash": "sha256:e9a6af227acc6506fa3f3e5f2d8ddca8384c7551f193fd323f95179b10fe795e"
+      "version": "2.0.102260",
+      "url": "https://canary.dl2.discordapp.net/distro/phoenix/canary/linux/x64/2.0.102260/full.distro",
+      "hash": "sha256:b757d40bc6cd13809854176a2ba1fd4b135ff3d36d48bcaf34c231795802450d"
     }
   },
   "development": {
     "aarch64-darwin": {
-      "version": "2.0.101991",
-      "url": "https://development.dl2.discordapp.net/distro/phoenix/development/osx/arm64/2.0.101991/full.distro",
-      "hash": "sha256:4abe369982a2b29f14d7c49e0ea9c6ec8d41247dd356fe65e67c2886b2733b7f"
+      "version": "2.0.102043",
+      "url": "https://development.dl2.discordapp.net/distro/phoenix/development/osx/arm64/2.0.102043/full.distro",
+      "hash": "sha256:7972bbe2487aa0dd95628c0283d8d2d259f3191e99681fb352540e6ddd48e198"
     },
     "aarch64-linux": {
       "version": "2.0.2",
@@ -23,33 +23,33 @@
       "hash": "sha256:86d0af33f9defaaae2e30450b5edc7518e26c1c74f3fedf28d051ff59846c403"
     },
     "x86_64-linux": {
-      "version": "2.0.101991",
-      "url": "https://development.dl2.discordapp.net/distro/phoenix/development/linux/x64/2.0.101991/full.distro",
-      "hash": "sha256:9f61eb27b665b2cdb22d77c286f62041c1a603a37b678565e51e9d8d95f1e141"
+      "version": "2.0.102043",
+      "url": "https://development.dl2.discordapp.net/distro/phoenix/development/linux/x64/2.0.102043/full.distro",
+      "hash": "sha256:7d77c3b393f61941f92a42d99645b19c43b705d450776570ec7ce0a825de6364"
     }
   },
   "ptb": {
     "aarch64-darwin": {
-      "version": "2.0.101966",
-      "url": "https://ptb.dl2.discordapp.net/distro/phoenix/ptb/osx/arm64/2.0.101966/full.distro",
-      "hash": "sha256:6cbbfd4724b2d448c4bedf8024054ece3043f2fc5fc8041d7fcf2c11f9a558c5"
+      "version": "2.0.102154",
+      "url": "https://ptb.dl2.discordapp.net/distro/phoenix/ptb/osx/arm64/2.0.102154/full.distro",
+      "hash": "sha256:bc75ff7405b8399ecdcea07b602ef6122ddb0cf6c26b34116b2a69f63314dd00"
     },
     "x86_64-linux": {
-      "version": "2.0.101966",
-      "url": "https://ptb.dl2.discordapp.net/distro/phoenix/ptb/linux/x64/2.0.101966/full.distro",
-      "hash": "sha256:cc55727a5e7cf3274d5e37e4b359918190f8cbf4efbb11abcb26658c663c201a"
+      "version": "2.0.102199",
+      "url": "https://ptb.dl2.discordapp.net/distro/phoenix/ptb/linux/x64/2.0.102199/full.distro",
+      "hash": "sha256:b28dfe095f2a66880903fbfdfdbdaa0a79eb1499ca88163ddacc79977df280d2"
     }
   },
   "stable": {
     "aarch64-darwin": {
-      "version": "2.0.101989",
-      "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/osx/arm64/2.0.101989/full.distro",
-      "hash": "sha256:1cf1387c7230442bb59565cc117f92edd3484f825f422bd0a57648fb0ee0205a"
+      "version": "2.0.102170",
+      "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/osx/arm64/2.0.102170/full.distro",
+      "hash": "sha256:7899e28d4deeb34a2382c777e67c19bba81bc34ec0172c85ddcd1ccc6b6391de"
     },
     "x86_64-linux": {
-      "version": "2.0.101989",
-      "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/linux/x64/2.0.101989/full.distro",
-      "hash": "sha256:8db3777b002af772e2d6240ce61cb8360a52ab2f3bd8ba2e8caeed51e3862a6e"
+      "version": "2.0.102204",
+      "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/linux/x64/2.0.102204/full.distro",
+      "hash": "sha256:5c07dec9a82f8b5510b1d90e95fb71ce053b2c0067a0a7b23f3b4768f601a46b"
     }
   }
 }
