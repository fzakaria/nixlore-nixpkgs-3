From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: 1.0.173 -> 1.0.177
Date: Sat, 19 Dec 2026 14:46:01 +0000
Message-ID: <604686.patch.44d38876ed72@nixpkgs.nixlore.dev>
In-Reply-To: <604686@nixpkgs.nixlore.dev>
References: <604686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604686/commits/44d38876ed72f20c92101c63456267e365f9c4ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord/sources.json | 530 +++++++++++++--------------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
index 3c11e52daa10..f42468d64e9d 100644
--- a/pkgs/by-name/di/discord/sources.json
+++ b/pkgs/by-name/di/discord/sources.json
@@ -1,702 +1,702 @@
 {
   "linux-canary": {
     "distro": {
-      "hash": "sha256-uzTAVqVbxFyskGfFPXrYHSWDDW3sFFbbbJM6zQou10A=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/full.distro"
+      "hash": "sha256-3ZPca4g2wZRks4rAZGc/NS4QqjLDQGKTRyxXtGWcs4Y=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-jbWqZh9BsP0TN9DVtZVkmLSyBXUvt3TvKoEPvt+eUiA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_cloudsync/1/full.distro",
+        "hash": "sha256-tLYupZYmSQ2B94XyZGQnQ/uxoCEQVo4oJGuTxikZdH4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-T8vEIeebdgcXG3Gt0PlcRtRkC8SfcYL0D71u/aUD8aU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_desktop_core/1/full.distro",
-        "version": 1
+        "hash": "sha256-yBmlQbWiMKh7Ft1YSan9XHgCSmFtw/XuIUGQhrgA97c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_desktop_core/4/full.distro",
+        "version": 4
       },
       "discord_dispatch": {
-        "hash": "sha256-AEdXq6aXdmjIIxF5ZHoIhYxqI19nmoKpOxqyAIEw5hE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_dispatch/1/full.distro",
+        "hash": "sha256-l8MjEBW+jYV0nnmgrsp9r59AwvYGnBzyfS+pKGQjFuI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-TzULoM8+PSZSGKZh2aMyJG+QLlbHYRb0VRE4B2zt62o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_erlpack/1/full.distro",
+        "hash": "sha256-550pSZmHB+D56Qwax4cKMRcQX8lQ6K80883F+D7Hx18=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-x6UxdFtOJ8NHXAkQFetgzjHg1M6gREVXvhX+09w/rEc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_game_utils/1/full.distro",
+        "hash": "sha256-IWDRVdU6ihy9WllOLQoBcAHz958x+lYMkFE4zoc2ERA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-MDuE22C1zcwU8JuL4prM58JQ24fRd3AdrUOahYyhskA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_krisp/1/full.distro",
+        "hash": "sha256-C6Qh7VJcpF4suCLv3+nVy6FXYVIgw1WD9YsspyO2flo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-6ytMdpTgz1FbZD1I/rBPBxDzplMiOrEoP+BrVrY+CNg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_modules/1/full.distro",
+        "hash": "sha256-/Kzz+qxJKbw68VVrROkk9JjjaO0JOH6+/PD61MjkyoM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-zJ4j9cex854rf/UEQ633BdGmVD4ikeUrZJs4ndnzUFg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_ndi/1/full.distro",
+        "hash": "sha256-92dBYHGrMhLM5Tzt4BguTzh1IGrH0vnWyPS/3TDk53A=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-RRgxRRp79l1VJ1aWVOTsH1KiZyFg/M+/NFi2OJB7/V0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_rpc/1/full.distro",
+        "hash": "sha256-4uNxDiOnVWnADGw1Iz9bPcXuX9Sx5IWBpxNzndvHOWs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-/rflH3SPDApTgJezgeMbeOBo2fctXQjE9HLYU3dLdX0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_spellcheck/1/full.distro",
+        "hash": "sha256-lS+3o2mWur4DBSl4HII/+xNGQ/3fars+fQP3Tjqcy84=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
         "hash": "sha256-yu6joEY97DrN9xtem788/O8hh4khK7yJCrjSWQd2hjo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_sysimg/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-HVgedMFpnQiuyXX+WqyKmsyrpPMqhsUfkTLv+OtR+Rc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_utils/3/full.distro",
-        "version": 3
+        "hash": "sha256-AhumrHWVszq6t2NSvwBkkeG/5hMFV7zpMnlHFLa6zag=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_utils/7/full.distro",
+        "version": 7
       },
       "discord_voice": {
-        "hash": "sha256-sfP48ve6Ig06+btc4RLk8smPp63mH6MgCZzfkAMDU/o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_voice/1/full.distro",
+        "hash": "sha256-D66a4ONqX/dQ9bJP9kshYbubL4GoWJm6v1miKj9QCME=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-1v9RQJukEX2pFZkZd3kcFOFyQ4rgODM4cvO9IaTrYww=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_zstd/1/full.distro",
+        "hash": "sha256-cUhTNs/xcsfLcpsENavUnMljFqgWe2WLpR5sZb1l8EY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.2553"
+    "version": "1.0.2600"
   },
   "linux-development": {
     "distro": {
-      "hash": "sha256-mNqNO+l7F0dKFdSoXw9hYfBqQlUz9Fad10J3pB4RZrU=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/full.distro"
+      "hash": "sha256-BW6T778jsMugZpuHCO7ThaBBRg9LfGeYEQEjNGRUje8=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-3NLEodPaxdJW4vx+9g2EFIhL7WSU1lIRVpqU3N3rhz8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_cloudsync/1/full.distro",
+        "hash": "sha256-Iaa5rd/fobfMlnVh1OrZuogN1EHk1io3Gxs2Maz4o1g=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-uEH0LnZeCeGQJL37k+b95QaMgDobh+02KRhu0i+C5Nk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_desktop_core/1/full.distro",
+        "hash": "sha256-2GJAEPT7bDJKdoiMz8P4rP7q+tRj7qpIGrhzACFfUK4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-zWxIjrkHxhV2G/iT1sM3WuiQZ7Ks4MzmhMgd+ILshvw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_dispatch/1/full.distro",
+        "hash": "sha256-3791UnQcG0ZI1KC+tukshxSnJK27pdSzITzoMAxQiJs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
         "hash": "sha256-UBEscWUY9mYwXZeapQMSHBCMqpBhXw3ppA3MePCAX4Y=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_erlpack/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
         "hash": "sha256-82WuPSbbENn9wV3Kj9jgzbcI+DU0GAFH83+oqJe9Fhg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_game_utils/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
         "hash": "sha256-MFYKBtY3T51CydwoXptKVRQRWgiPD3xC57oWkDoFVtU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_krisp/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-B/5juNjSJToB8CveM0ehz4bdHAOd7MO+irwxvY39Pm0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_modules/1/full.distro",
+        "hash": "sha256-liGk9a7fXCRIXVzIYgwBRQJ0OaC6RcnYj4Y/ihAT1ns=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
         "hash": "sha256-jcHsEX+Uo1SfAPmqVquSuHZ/FgGge47TitANV7opOd4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_ndi/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-5A6UTBp7sIev1Jr81D1uK3o5yr6/H4cHKaeNhpfjx1A=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_rpc/1/full.distro",
+        "hash": "sha256-f45nRajRgdYArJi8Ky6DNDnKRslUqOUFsVoIozK67Rk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-TQSlW0lehvKCV1uP2lYeFvvS5DJShlm/NuGkuUWjNoc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_spellcheck/1/full.distro",
+        "hash": "sha256-xJHgQqptRX/z+KSYDpfnz3/SWt13cn825d50P1LdXRY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
         "hash": "sha256-8iVGitbdybR7tGrRj/Ud7ZXUfvAgGlHtJHwws8prTpU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_sysimg/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-Q73+aD7D4VNUZ1CguoZjR7xPrYogzLPLo80QdyzILjw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_utils/1/full.distro",
+        "hash": "sha256-s1eqGuB4nRIjbyS/KRZ7Cv/x3DqKlVh54hZtkOVBvzM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-9fXXbhIsd+NWVry2nZGe2s/3JVp2F43oKpBV0QL+IvM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_voice/1/full.distro",
+        "hash": "sha256-POtkvhkYy354VdkqDggvoiRByRuEfQbv7V2OMNBhUQA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-3X/zNd7+qVh9ZKo+MhYQXS/ITy3ZzHZEe69v05laQ3Q=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_zstd/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1041"
+    "version": "1.0.1049"
   },
   "linux-ptb": {
     "distro": {
-      "hash": "sha256-SW9ZhTymarBXnlDO81IDv2tQ/x7+sN7yIgPHaqwT18Q=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/full.distro"
+      "hash": "sha256-htbqb8F22BpZpKJg4i07++mXD3wao6uoE7xMY4ooCtA=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-JN+S0fLhjbVxvu7zjty0Q8Ye+wYE2zWBbzQTmO7XLqM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_cloudsync/1/full.distro",
+        "hash": "sha256-/AzUWQdxZiBZvpbnIgaos/MYB3mdlarpmhK1jbTB4Ks=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_desktop_core/1/full.distro",
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-Ccg7EKVH7svObyNZ4Eu69EGyG13uXjIhA1/HLfzr2BA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_dispatch/1/full.distro",
+        "hash": "sha256-SshlHjJmvbBP2F4e1jhxA4VtRTWFH5hJJ0caaXKo6/M=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-8Z/TDpHTH4lsAW9/FVDCDnWCEzWBZXGRJUam4CIek2c=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_erlpack/1/full.distro",
+        "hash": "sha256-AMnTDt/OVdr8Z4Xqkz8J9dfLWFTi8X+P9m7Qc61wm5U=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-fBOoSbWuUCcOn2FAKCE+w+nq+4zTrMiFw7hXff/Clj0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_game_utils/1/full.distro",
+        "hash": "sha256-Rd6D/AJ3KjDcCe/39aj8FMGkRe5F+FjmW8M1Li7GxPU=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-0K9tD+B/2ccP5exX2rGx8B3xNIgN+POC/nnDrHUQUIo=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_krisp/1/full.distro",
+        "hash": "sha256-w6crnnaZjcIgwKi7qUoZRGBx7xHKpGxxbhOHRGMizqs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-apr/16vbWoTOeLQqEPEFwdnm3eYNtUKw8/cZGKAXHg4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_modules/1/full.distro",
+        "hash": "sha256-er7y0lH/0wMYXuFRrucTgIrrrAtQxaJ6a8Aq9o9XB+8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-XxG1msLkQNix3n38BtQ/NMxX6i4/wvT1eBj0tM4nAJw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_ndi/1/full.distro",
+        "hash": "sha256-T/MceBMYurqOj6j03/AGXBNH1Znth+5UebXjhCVGTao=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-9YkpeZBOkQRMrWK8DHl8RHXyfx6QmmXSsdL9tOR6kcc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_rpc/1/full.distro",
+        "hash": "sha256-m9pav4g/PVCWsXDDBrIlXrG2Kb2HzZ0PkdgbwdvRM30=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-QmXRI7nbQQA/C/L8u/iyr1WM26oDKbycYyugfIkmdow=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_spellcheck/1/full.distro",
+        "hash": "sha256-y5aKNUxGWVN1vCrsFMmmRqK1QNAmG4qG8PClozvJf68=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
         "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_sysimg/1/full.distro",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-aajR02nNaZrAIzu+1KLZZ8rnWzjxhUnw2JOSlbZF9h8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_utils/1/full.distro",
+        "hash": "sha256-ldEGaAhR3x9SoBkwFUIoeCjNdAvFTxMojnofwOYRl4o=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-ywfLUSGdNnO9UQfdCKa4ZFyMIl5B+ZQhZAePHJQnzzU=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_voice/1/full.distro",
+        "hash": "sha256-5DJ/vs2SC90ySh20Z+GL0t3jJbQAaB5CmAkHQOldSlk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_zstd/1/full.distro",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.231"
+    "version": "1.0.237"
   },
   "linux-stable": {
     "distro": {
-      "hash": "sha256-j2vRAbyDDid/SW7y0PVBHRa5PaT7e520ZF8YPQotpq8=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/full.distro"
+      "hash": "sha256-gDRxPuHigKG9K+8famQC8VyN9VunMSvd/l6eAkI4HvA=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-JN+S0fLhjbVxvu7zjty0Q8Ye+wYE2zWBbzQTmO7XLqM=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_cloudsync/1/full.distro",
+        "hash": "sha256-/AzUWQdxZiBZvpbnIgaos/MYB3mdlarpmhK1jbTB4Ks=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_desktop_core/1/full.distro",
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-Ccg7EKVH7svObyNZ4Eu69EGyG13uXjIhA1/HLfzr2BA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_dispatch/1/full.distro",
+        "hash": "sha256-SshlHjJmvbBP2F4e1jhxA4VtRTWFH5hJJ0caaXKo6/M=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-8Z/TDpHTH4lsAW9/FVDCDnWCEzWBZXGRJUam4CIek2c=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_erlpack/1/full.distro",
+        "hash": "sha256-AMnTDt/OVdr8Z4Xqkz8J9dfLWFTi8X+P9m7Qc61wm5U=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-fBOoSbWuUCcOn2FAKCE+w+nq+4zTrMiFw7hXff/Clj0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_game_utils/1/full.distro",
+        "hash": "sha256-Rd6D/AJ3KjDcCe/39aj8FMGkRe5F+FjmW8M1Li7GxPU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-0K9tD+B/2ccP5exX2rGx8B3xNIgN+POC/nnDrHUQUIo=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_krisp/1/full.distro",
+        "hash": "sha256-w6crnnaZjcIgwKi7qUoZRGBx7xHKpGxxbhOHRGMizqs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-apr/16vbWoTOeLQqEPEFwdnm3eYNtUKw8/cZGKAXHg4=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_modules/1/full.distro",
+        "hash": "sha256-er7y0lH/0wMYXuFRrucTgIrrrAtQxaJ6a8Aq9o9XB+8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-XxG1msLkQNix3n38BtQ/NMxX6i4/wvT1eBj0tM4nAJw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_ndi/1/full.distro",
+        "hash": "sha256-T/MceBMYurqOj6j03/AGXBNH1Znth+5UebXjhCVGTao=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-ce9eed+yDEUV7S4WL9jW2DxEA7X3AVx0nM9R/BthrFw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_rpc/1/full.distro",
+        "hash": "sha256-E7IDAhllVoiuxY7UNVPilpzwVHNcbY3xmFaJIP5P3xY=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-4YDM+wQut/RBMhkhxdxmsninQJRW3lfpD/jt1I0DE8s=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_spellcheck/1/full.distro",
+        "hash": "sha256-aUSw53kBHXv5QHUlKrYzaqLseIrrnYjWdQU/6bBdEsI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
         "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_sysimg/1/full.distro",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-aajR02nNaZrAIzu+1KLZZ8rnWzjxhUnw2JOSlbZF9h8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_utils/1/full.distro",
+        "hash": "sha256-ldEGaAhR3x9SoBkwFUIoeCjNdAvFTxMojnofwOYRl4o=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-I097rVJFaZxh7hEV2/LzWApJcLeSFSMgi1eYSxU7OCo=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_voice/1/full.distro",
+        "hash": "sha256-b32xHMPcgF0142X9K51Tn+8l0fGOrmNxcSAXM93VA6w=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_zstd/1/full.distro",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.173"
+    "version": "1.0.177"
   },
   "osx-canary": {
     "distro": {
-      "hash": "sha256-afOZKppiuNHqs7eDnTk6GLyQ13g2OUzErNRFeSGRTDQ=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/full.distro"
+      "hash": "sha256-KhFZTAC1a50fkfygJ9eT3qrdoHgwCDrnd2NFu85iBPk=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-Nq26xDqqrs82i5Om4mk0LMH8RVVRq1MsJlqFx07hq7c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_cloudsync/1/full.distro",
+        "hash": "sha256-RuHahYynw7KqFZoCvGg3RqF6o2murD0lH94fBm6/E3o=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-T8vEIeebdgcXG3Gt0PlcRtRkC8SfcYL0D71u/aUD8aU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_desktop_core/1/full.distro",
-        "version": 1
+        "hash": "sha256-yBmlQbWiMKh7Ft1YSan9XHgCSmFtw/XuIUGQhrgA97c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_desktop_core/4/full.distro",
+        "version": 4
       },
       "discord_dispatch": {
-        "hash": "sha256-6LFE+Xp4EXTKx+TZquzG/Nq3WREXunfa2/4BusSGeyA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_dispatch/1/full.distro",
+        "hash": "sha256-ZnMOK1W1N2fKHBoLz0kU+DDAH8JgrNUjhbyfn9qdOQo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-r0AgGnhRCtS42wvrC6XcRA3uar2N8szeLI77q+3opPA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_erlpack/1/full.distro",
+        "hash": "sha256-oTPxPNM2NndikGUjDIsSgi6Fylfkwby99rl3VWUcFtI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-0B4NI5NY6jbLwIJQ6KoIKGM4sPjThLd7aTnjTK9uuS8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_game_utils/1/full.distro",
+        "hash": "sha256-H3GaArRXNQ+78KSNNep57i0BQ4eleBGdUkRopiy9lng=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-iRnK1S4ASWznXDRkNZjHqB4B8NexTjsxP7+0a+arQ9k=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_intents/1/full.distro",
+        "hash": "sha256-gxLkf8uuEF/NzNMGBKq3SP//2UW7IzTUu6oUUSIprfA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-CmONDmxnhzB7bk2Dg31QN0Nw3g4nQeK06rpLB4MdgQU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_krisp/1/full.distro",
+        "hash": "sha256-u77YzCOkogLgiPp/xsrzZiCrt1E/z8Pmy3pNXc/egkg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-AT6yfUGKeHOKyCLAk8jjw5MK0OwfxTXokgEjI8P3Qbs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_modules/1/full.distro",
+        "hash": "sha256-+yymNLk6VCC6oUfXi6prNoSd/lmOcEKZBgmVdBZI45w=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-gn73Z94EYf97yTlMAY6G7VyYRwY3FzLFMCSoRgykTos=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_ndi/1/full.distro",
+        "hash": "sha256-WyRdpJvTGzX7OBmVpWe2rrJbQOEcN2bL/62Qc4WgZls=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-vYMg1iRkL5LTN3OhykXtZdC4HjDDwz6kqrjEinonpJ8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_notifications/1/full.distro",
+        "hash": "sha256-okt/iBQ6ciZmd/eQUJtqYg6ATBIyPITajaEvE1l283c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-K03NooaSD92O98O3uU2Cw1CBjZ+yBT/uKar66VxHE2s=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_rpc/1/full.distro",
+        "hash": "sha256-MJt9mvEfxNkMIqtgCmlZM4+8f9c+xh65/F383mpzBmI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-E9AU1N2JeZcLw6hD3Gd9xzpbfwDa4UfWGQMAQVWW1Wk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_spellcheck/1/full.distro",
+        "hash": "sha256-whQWrkkimCC06dVSbmGpBfeqDBm7YlDlvOUrJlyGiQo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-4FHzxTkOk/OAMuTO8fHB9wfsbgkkAfIhKIhQBW7Doqc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_sysimg/1/full.distro",
+        "hash": "sha256-KwbYklhBeBVfIhD/ppGKH62yTC6YYfLa2EcaTK9sgKw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-jnn1tKm3e4bW/9HX/sErxq0EXJEVpYycJTl/F9kLUto=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_utils/3/full.distro",
-        "version": 3
+        "hash": "sha256-680HczMSUemN9a2P/E73ynHEGytwsqUeXXbjcpVLe84=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_utils/7/full.distro",
+        "version": 7
       },
       "discord_voice": {
-        "hash": "sha256-bFLsamCKxtK6Ikbch91Rlxto9kFBLhpKZOCBG3Pcw0o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_voice/1/full.distro",
+        "hash": "sha256-SImZ7iUQ4RQylWl4MXtZwjvIMzA8E3z40d2TI3VS9wo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-jRfftXJ1JkQQvAZBAwyUnVhYMZZr+sFg4CDxRlNt7io=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_webauthn/1/full.distro",
+        "hash": "sha256-4O77yHW7mViksgqOc8HM6iIyDA3dqJ2NpdDv54V+NOQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-0s6vHCL7j79YkOMae5FOs0isuFEK9neFFEWfeKUKJF8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_zstd/1/full.distro",
+        "hash": "sha256-gZQHgXZU2gxjfEnCkiLcOKezNj0F48FmhAlYh9oFtLM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.1634"
+    "version": "0.0.1681"
   },
   "osx-development": {
     "distro": {
-      "hash": "sha256-qDM1xkDv7RXWGn6kquoApqI0HZhIaATcwINeUlaC0kg=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/full.distro"
+      "hash": "sha256-UJ7WyMJfPEGiHcoO6TQIDhE2YSXJV60Bl0t9K3/LYaQ=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-zMyT52qnme7SN//afB6flPCIRUhXXDmMYKC+rEWP1Ik=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_cloudsync/1/full.distro",
+        "hash": "sha256-G5hTMmnjmh/xXFpJ1MlM4xSk5Hj8j8yrfc+JNjGLldU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-uEH0LnZeCeGQJL37k+b95QaMgDobh+02KRhu0i+C5Nk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_desktop_core/1/full.distro",
+        "hash": "sha256-2GJAEPT7bDJKdoiMz8P4rP7q+tRj7qpIGrhzACFfUK4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-K2/Ifm1z9PdvXqe8nUBO5AVtd0LxOQ0hZCeXEkemqzE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_dispatch/1/full.distro",
+        "hash": "sha256-pLkSlaYQGcFu+vonYf3AgKptNZ6cSGDIZ3iewne+V+s=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-5VEGLxZzBf8oPMnvFOnvJXi7OuMaogFVS8woB5Bx1lA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_erlpack/1/full.distro",
+        "hash": "sha256-ukFFQbh8aEgmbYPSOHeI4zMHGPxm8+44Vq3+16renxQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-EaOR+o1iGTbmBBEauwSqwmNITJYcDJBskFBY4D/exLs=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_game_utils/1/full.distro",
+        "hash": "sha256-KuZqVAYktSVIGL+mV33K3Y8qzBmrGjZG45Kz863DCKE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-DeTeg5ZCCacekWl8uYAQEHaa5LghEgPQQPrKWdc+U8c=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_intents/1/full.distro",
+        "hash": "sha256-NZaDF8RKFpKUsYZG0OZE3KTdjRIh1FEospHvxym77PQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-nCYTpfxGTTSoBbMB4/ircQGVa4/F/PjimOyqBNobyZU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_krisp/1/full.distro",
+        "hash": "sha256-HnHhsgevWv6GJfDgamehfqW6WaJriLBkxBPJa+TR93s=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-BwQM70cZTsdAirsP7jMfsPS50QJNhFq/6EXr79GkU10=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_modules/1/full.distro",
+        "hash": "sha256-IG9W94IWAm5x6RqUGyZyXA+1le0YskT3iDii4NT1AVQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-yeAMJ3yNfJr4xUKKi0cwEMpefOHtFMckk6E0QbpdSvk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_ndi/1/full.distro",
+        "hash": "sha256-IbrCy99KHnx4lVGx6qo5ATsKCBDO01r6wPLRARZADUk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-LGn3JLzzZnBXx6vAhkd4iI5SPF8Orv0JuPjwzcOwSRA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_notifications/1/full.distro",
+        "hash": "sha256-lmNFWmpf1mtb0vhsELtrd6h/wXWP6zhLp2PwGlxD4Yk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-q9Aq+h92N5ZtvYkCg2UpQyhcGbj3VflX71QqLTNc73c=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_rpc/1/full.distro",
+        "hash": "sha256-pi6NHKBc2gvNqJ0cEWZ5Uk+W0XW+l/EyFF4VlmUVWLo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-3Ag22BSL1dHLwEjixokKPjMymCrKcF1sSV76TOPxx+Q=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_spellcheck/1/full.distro",
+        "hash": "sha256-bSeC1zeAKeJBSYakohjHlxwUN04VGWpvdkb22Y/nf5U=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-UemgXzgl9sCHRu1Rjbvtng3T++GIhVtmNyDTEaw6jQ4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_sysimg/1/full.distro",
+        "hash": "sha256-EZ18fhFDWHs5L3Gsju7OisyuCQMnzAlOhAbhnjqdFJw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-T655ccfhN+r34FbE2z1YKfgXvwEO95eGUKFUCepMnWQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_utils/1/full.distro",
+        "hash": "sha256-l9b5GYMGKQB/oXixPp6Zewzgk6UDyhOKQZS6iJujszM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-5kboikzg1tJ14tCmfThWHKc17i8RpVzb50Awu4OJsdE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_voice/1/full.distro",
+        "hash": "sha256-OpZ32XKtpAUKT+IDRnGPh+NxrqiQPz3M1OATjyNwd2w=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-NepEwFFRGIYdqtfSUbOArQYR1o7tY5i3eWmB8LQmI98=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_webauthn/1/full.distro",
+        "hash": "sha256-8cOobdN334hujrhpt3no8FzqQW9fZSn4wXcEsF/EbRo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-Cp7NwP0dt5ige7UupSeTqZq4vsXrzEAQoCHSiuwceC4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_zstd/1/full.distro",
+        "hash": "sha256-SLGQ8f0+IHQwS7RuO57+X+Y57QPE+8BfAr9KLCWYnjc=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1060"
+    "version": "1.0.1069"
   },
   "osx-ptb": {
     "distro": {
-      "hash": "sha256-nVTzSXXX8VoPghGhI8ufrbbnHq/NWv+ckbgGGdcLM0U=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/full.distro"
+      "hash": "sha256-txFB0H489va3EPAkfxGGX3pARveMoeAL0ztgt6GNI7s=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-as+6qwdLu8hY+0Alw4DZJwrCu+qNkWzhZgVB2kNZGuw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_cloudsync/1/full.distro",
+        "hash": "sha256-Un5ZVwXIf7or7GdCp+eVK3PP0OEooOU/iLR8cObuX5Y=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_desktop_core/1/full.distro",
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-72zJAius1qC5znV7tKmyh3AYfwB6JWwWLltiWuqoXnM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_dispatch/1/full.distro",
+        "hash": "sha256-8g0BVnkz3B16bBE9g5wB1tx1YKbuuSL/ayRWlBlUgv0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-ERxdV5RdjNvJvdUudzrUl0m1s8SsnJRZoa0xRXkQZv8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_erlpack/1/full.distro",
+        "hash": "sha256-8/nYDgR1wplpQtOU0tQNWTDV5y3GB0D/UG9abR7+WFs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-Qr8/skJUytPIrRpI0OXMsxss5RHgnmWYYE4tJEmrck8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_game_utils/1/full.distro",
+        "hash": "sha256-d7/y/nfdBo7du5rnk7Irvg7+xmenEgFZ0aXfGawNG6o=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-n95pUQlCZCT/x4La5cvZ1pJI2sWm2H/N/yA2aKLtdSs=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_intents/1/full.distro",
+        "hash": "sha256-1v9htoP7L+mStueO+I+7oOZ4IatBjFQXqxgMpQvQNus=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-QHyXNZS2LzjS/04zVULC1KyT3OUK23/exutYKNPwwaU=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_krisp/1/full.distro",
+        "hash": "sha256-S8Rwcm9NFP2dnQM/WJof89pG/RDIiQ0DUEQb7gVwoWg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-2LYnSHLcaeuzsp5dvtugr9P67SIPB3uNkH7x9JUm5ww=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_modules/1/full.distro",
+        "hash": "sha256-42duyXg6G/m0jd7ICtFGl1s+AmDlgH/56JAb1yACzLc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-skgjtqIjeQ68NZrHjx0y1e4xjPp/Gk9mmhsTwVCxZuA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_ndi/1/full.distro",
+        "hash": "sha256-dQUy4YrjjMdPxvGu4A/Q8XZknD/I0txu94/EVpI9CYQ=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-Upp9oYfXH80xW9Bj/aBnRUb3mbRL06wQ1zhRAnFB+wI=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_notifications/1/full.distro",
+        "hash": "sha256-34fuia0Z1TDQM8FbpITXYDhuBm7S7vL1epQn4CA3/YM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_rpc/1/full.distro",
+        "hash": "sha256-Eq4ML6bEDNKB+6ZhX7LN20suYaBO05idIzA0GaflqKs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-2HHFQ+y+n05HkaBn9uOWkJw8yKSR/QdTzsE/ktkpX/g=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_spellcheck/1/full.distro",
+        "hash": "sha256-tqhsARwPEOdEY+tMG2WSooUMAZGMuluWWh6yQVSFWIQ=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-zdVOlZ7OypaRV+CC5UkxPxPMU/PHteJzJKT1KV0jtxM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_sysimg/1/full.distro",
+        "hash": "sha256-xWdhckQr2U9n2O8GBstmzQaUL1J48MyBthatBibFvoc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-BI13grtmgw6b9JskaDKEMDj9+XeKgPwjZ4yrQrMrq10=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_utils/1/full.distro",
+        "hash": "sha256-EgeutWTgzJhTmWkLpMwKYFNI2mgD59BjUHKgd//5JJE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-JWoAbRZDN53FhZYCHLnTd7btgMWx+vYrhKGUhVHkuwI=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_voice/1/full.distro",
+        "hash": "sha256-4GjvkhWOlbIQdT8NzLnwJCLeP09igsxLDVEaxhTnBeA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-IOXNO5lFUSnLL/FouoS/JJebIGSxE6H/w1sUgZ6dlmk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_webauthn/1/full.distro",
+        "hash": "sha256-FX3UTJ1P1IIIIoDdH/GpT9FHuJn1c+WvbCuTR3HjgQo=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-22KeolyxX/+EDdoxrSE8omKSnv1988BcD5sWhdkhYuM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_zstd/1/full.distro",
+        "hash": "sha256-JWasr9NLaZOEyAJoe+fZ53RPMzcgvY7Vh2wR40QPCTc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.275"
+    "version": "0.0.280"
   },
   "osx-stable": {
     "distro": {
-      "hash": "sha256-JWCfxcbH/kptCzLjO2fwz7IOZktKICQ9cdAxdtipuQA=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/full.distro"
+      "hash": "sha256-PgHMUz+T3cEyJ1dYde0swdvIzyFfUJEqM+53IAG8GmQ=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-7mlpypBBV0ohcSQj+vWsVTiqwpjxGQbKh30/oii2ySE=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_cloudsync/1/full.distro",
+        "hash": "sha256-mFVdMdv2Y5HI6Rg04Gs8PhYebQbWWku69FNhmYw7eRs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_desktop_core/1/full.distro",
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-0/bgFhgraFFy9e8G5sGmc2Pr/0Hru2aPARKvdF2YtTs=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_dispatch/1/full.distro",
+        "hash": "sha256-HfS5U9ebu+BxzmzuGRFVKScHul+FWIHOeCDKAPxnqb8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-ADUQxZ4ch41hL8N/yS/bCnX2OwiJjeN175ELr+Ar0yU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_erlpack/1/full.distro",
+        "hash": "sha256-h51c/rfOrjNvuI+ODkWVBEXEDHm2n0xQyOhx4+vYnLc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-Qy427KtInct3oDkD/lgoaKWSvFqyvhfV0erbc0vjUjU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_game_utils/1/full.distro",
+        "hash": "sha256-ccgtzWoKdMl6yj8oITUamv0o47TsBuiA/GwoR7t5VgY=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-pgOHqg2qMtHBSWlpZCyWBGWXOXSpwby9UrFI2uKiOYA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_intents/1/full.distro",
+        "hash": "sha256-Bn6Uovzfc5ho6rZkLzmpDNJyDUSv9eE9W2sRPkaOLPU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-lSrq5MkJVPViIFNn79takW4oAbClp+PQ7IrRwBptSss=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_krisp/1/full.distro",
+        "hash": "sha256-i9bHChAEf3JzS2zzYlDGPWsRiA2di/VmnKBquQCb1UQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-yvO1VCsbymRVGbrPtnK2JliN6HauHML33+6MfRdwWMs=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_modules/1/full.distro",
+        "hash": "sha256-iBs2SkjVTp92qw3anGUt16g4b9L58/PhCE5wAZ+raWg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-Hoc0wzvKgU8zSVydYCXoJBx+ziSUm0cm9dTRVpNmqYI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_ndi/1/full.distro",
+        "hash": "sha256-KKOfScZHJcu3uu7DiwoiaTVtmiCNvf3BZx8zdfDAMSA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-Iu4w6ktwM6eBHO+qFd/pvRiNXh353pJzbyULg1RemEQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_notifications/1/full.distro",
+        "hash": "sha256-nUfHxPdSZWORfkHv9X/YC6l2y+I1Q2WRk2hjupKW9eQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_rpc/1/full.distro",
+        "hash": "sha256-Eq4ML6bEDNKB+6ZhX7LN20suYaBO05idIzA0GaflqKs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-lGJqXkm+yTCzvOfct8tm7N27ghiMjLTc5qjJ2s7E8Pk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_spellcheck/1/full.distro",
+        "hash": "sha256-MNpBG4uV0LofJYq/x27sLY0GKo00kayPnswRiLnoK9o=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-RD75QP+goryGiNaduOMKdGtO4BEp8EsGVBZpIuUnvhQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_sysimg/1/full.distro",
+        "hash": "sha256-/CbXhqEjb3sQouGwwP8KwVCT2tUxcBa42p7Fe5/Ie5U=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-MPpZ0risIORXwJ6JWsSAhm50eKA50I1zsCz4oR5JX8E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_utils/1/full.distro",
+        "hash": "sha256-cntmApivc0ip7HNdLZSFKzCoT8paPcokSzFWE6exaDc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-M3Ytn+KB4ASrwlIcSqu0scjtpDvDo02QWflkLEckQjg=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_voice/1/full.distro",
+        "hash": "sha256-zqtGaHYbVAMvcdF8gTzR0bFFd3/WJQiuDo29YJjL8GM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-WLVF4OOhV7JRPclX2/IgrJH7gwjrc1h0W8H+O+lowVI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_webauthn/1/full.distro",
+        "hash": "sha256-qes2KopvJC5gZqvBv6WfE89AAWPjZgEMdgw2knh7Hj0=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-lngKu3qaa5j0xiRkQEfHBioirfw0ApoZqp0VDbYVM58=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_zstd/1/full.distro",
+        "hash": "sha256-VzKrvTkIkPlb7o1odUijYacaFt+CLZ16fJsRgRm5828=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.426"
+    "version": "0.0.429"
   }
 }
