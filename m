From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: 1.0.173 -> 1.0.174
Date: Wed, 16 Dec 2026 11:47:42 +0000
Message-ID: <603160.patch.6e4b69c25f74@nixpkgs.nixlore.dev>
In-Reply-To: <603160@nixpkgs.nixlore.dev>
References: <603160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603160/commits/6e4b69c25f74ae4bf727c8bcf443ded5d1885e10
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (deepseek-v4.1-flash)
---
 pkgs/by-name/di/discord/sources.json | 58 ++++++++++++++--------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
index 3c11e52daa10..752364d0062d 100644
--- a/pkgs/by-name/di/discord/sources.json
+++ b/pkgs/by-name/di/discord/sources.json
@@ -241,83 +241,83 @@
   },
   "linux-stable": {
     "distro": {
-      "hash": "sha256-j2vRAbyDDid/SW7y0PVBHRa5PaT7e520ZF8YPQotpq8=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/full.distro"
+      "hash": "sha256-qckettHWJ6FnrHDuIKeMEwcraIESdaTIG6T2o2fqt9g=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-JN+S0fLhjbVxvu7zjty0Q8Ye+wYE2zWBbzQTmO7XLqM=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_cloudsync/1/full.distro",
+        "hash": "sha256-X6Dwsp1gR022t58c+0BQHLPkjXtuhi+zDVgv3/phHTI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_desktop_core/1/full.distro",
+        "hash": "sha256-LzF52EaU8tL1UYCrlNzfYeNhb+3C1lbGsPru1deJNDA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-Ccg7EKVH7svObyNZ4Eu69EGyG13uXjIhA1/HLfzr2BA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_dispatch/1/full.distro",
+        "hash": "sha256-+sr0Cd7jrPXczhYk6NesN59NA/APv/tUYfGTN2auhX8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-8Z/TDpHTH4lsAW9/FVDCDnWCEzWBZXGRJUam4CIek2c=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_erlpack/1/full.distro",
+        "hash": "sha256-pIJsf0SpXTaHjB4X6tF1waY6tu42h8qoVIu12Hg+hqw=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-fBOoSbWuUCcOn2FAKCE+w+nq+4zTrMiFw7hXff/Clj0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_game_utils/1/full.distro",
+        "hash": "sha256-Lkq8zTTx/fyc7u25pIfR2WdgZ7KBRcBSDrZOIsX9kI4=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-0K9tD+B/2ccP5exX2rGx8B3xNIgN+POC/nnDrHUQUIo=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_krisp/1/full.distro",
+        "hash": "sha256-nH0B7pE2diHGRAK6OQe7whkGdIVml08lfSd3CpQWuR0=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-apr/16vbWoTOeLQqEPEFwdnm3eYNtUKw8/cZGKAXHg4=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_modules/1/full.distro",
+        "hash": "sha256-5/IvAt9xHqb4OOtI2vKZKPBy7+XA5l7yF0Qm9nopaQk=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-XxG1msLkQNix3n38BtQ/NMxX6i4/wvT1eBj0tM4nAJw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_ndi/1/full.distro",
+        "hash": "sha256-QN/gazFpmmS+H9VTks20k5jnxxm6p9xHWaXliYQuerA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-ce9eed+yDEUV7S4WL9jW2DxEA7X3AVx0nM9R/BthrFw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_rpc/1/full.distro",
+        "hash": "sha256-ZeKZwAvaQBbE5kFIVBo2PBY+mlJw5PQXFhrt+iOQgdI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-4YDM+wQut/RBMhkhxdxmsninQJRW3lfpD/jt1I0DE8s=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_spellcheck/1/full.distro",
+        "hash": "sha256-JluUEoeSjRru0v3Cm5T35srggEfu+oY/CPzXviqaiZ4=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
         "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_sysimg/1/full.distro",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-aajR02nNaZrAIzu+1KLZZ8rnWzjxhUnw2JOSlbZF9h8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_utils/1/full.distro",
+        "hash": "sha256-3mUsE6+/H6WQZ/HZoSyN4hHxkFwjC3+XkrNNs4O9MzM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-I097rVJFaZxh7hEV2/LzWApJcLeSFSMgi1eYSxU7OCo=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_voice/1/full.distro",
+        "hash": "sha256-UD7gRtf7pZCaqG761NIGe84yGcWPvL1ID9TxAjZwpUo=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_zstd/1/full.distro",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.174/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.173"
+    "version": "1.0.174"
   },
   "osx-canary": {
     "distro": {
