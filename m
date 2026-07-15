From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcvideocacher: 2026.5.2 -> 2026.12.13
Date: Wed, 15 Jul 2026 06:07:40 +0000
Message-ID: <542092.patch.cc8969084bf3@nixpkgs.nixlore.dev>
In-Reply-To: <542092@nixpkgs.nixlore.dev>
References: <542092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542092/commits/cc8969084bf32f7680233baa019f3265965450f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcvideocacher/deps.json   | 224 ++++++++++-----------
 pkgs/by-name/vr/vrcvideocacher/package.nix |   4 +-
 2 files changed, 114 insertions(+), 114 deletions(-)

diff --git a/pkgs/by-name/vr/vrcvideocacher/deps.json b/pkgs/by-name/vr/vrcvideocacher/deps.json
index 85fbc65658e5..b45f9d13a62f 100644
--- a/pkgs/by-name/vr/vrcvideocacher/deps.json
+++ b/pkgs/by-name/vr/vrcvideocacher/deps.json
@@ -1,103 +1,103 @@
 [
   {
     "pname": "AsyncImageLoader.Avalonia",
-    "version": "3.8.0",
-    "hash": "sha256-sfIxMXp9DA502O8XrYIuUe/H6UE7ma25cs6C/73XvT8="
+    "version": "4.0.0",
+    "hash": "sha256-bhj9pOTTS7+lqhJrPSYnF5/4eJOSCflsJjyPbZHZeaE="
   },
   {
     "pname": "Avalonia",
-    "version": "12.0.3",
-    "hash": "sha256-HQKjBAcw3oX+CrUIdoWGw8YP5WqSogH9n7tWXo+VchI="
+    "version": "12.2.1",
+    "hash": "sha256-Xq/hjYa4V37iPZ5bEsuR3CBcB9gM8N8tB0ACcMrjhH4="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.25547.20250602",
-    "hash": "sha256-LE/lENAHptmz6t3T/AoJwnhpda+xs7PqriNGzdcfg8M="
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
   },
   {
     "pname": "Avalonia.BuildServices",
-    "version": "11.3.2",
-    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.3.15",
-    "hash": "sha256-gvL+wVIT8K6LL2Uf2WJmhlOXO1EE8oo4O4aX6FiYLvg="
+    "version": "11.3.23",
+    "hash": "sha256-0JGqo7h0jpvFxTrQBrFt4r16faZx0lwKcr8cfW+EEHg="
   },
   {
     "pname": "Avalonia.Controls.DataGrid",
-    "version": "12.0.0",
-    "hash": "sha256-PODgcJLMZaHtlzh2Wes8od5UT/PVzbT8s5ymxfM4aXI="
+    "version": "12.1.2",
+    "hash": "sha256-EKv+UnSScgONwbIY9NLTRHyGlK9QTCvXIT/bFP+13Go="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.0.3",
-    "hash": "sha256-0I/A58Xp/qPNhM2VkbprWCDBltFf4unz+hFtQTmlacg="
+    "version": "12.2.1",
+    "hash": "sha256-wqA10ZOzkRiKizs6HZQQWYJq8uAPmh8i1WFhLbRPP4c="
   },
   {
     "pname": "Avalonia.Diagnostics",
-    "version": "11.3.15",
-    "hash": "sha256-7kjJ6Oajamsrdbzpp4sHVEEWlO9utrjSb5LFtNfdGnA="
+    "version": "11.3.23",
+    "hash": "sha256-aV4Mgg3cOUhROCqHoWnTQdCCNuGR5IAa0TrHKYqWyt0="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "12.0.3",
-    "hash": "sha256-tw9WtZ2Gwlw2O0Hi6RbwjQZ8Eocnpi+rbyY7wd/KKu4="
+    "version": "12.2.1",
+    "hash": "sha256-8VQC0OWqb+zGH0clGkBid97wOpdEDlx6tF+fO94cRr4="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.0.3",
-    "hash": "sha256-9zy+u7Qcnoy0u8cBT+NJYRSJWotcxoP2P+LVm4MimEY="
+    "version": "12.2.1",
+    "hash": "sha256-GE6MERQx0F0ZpMPpXwCdPumuHLyQHv9H5IZZjky63bQ="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.0.3",
-    "hash": "sha256-571IeyjElPPJjiIimYRYON3OZt2qLSsWRcfP+sZ1wt8="
+    "version": "12.2.1",
+    "hash": "sha256-Xfvt8otXb/D7x27qN1Y51PU57KnSLL855IDrOfgswlw="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.0.3",
-    "hash": "sha256-vKx8B90ltSMw0zRFuAmYYRPac/aoEAuUMFNLKpnz4KA="
+    "version": "12.2.1",
+    "hash": "sha256-Oqb+8itsd7Gwsap+l9sYZGFdYlm+5VrLRJQ8+/avCiY="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.0.3",
-    "hash": "sha256-bcSVuvKi9w4u/nJsfTM8GcJIUj5KOXB8AmROhL1zizA="
+    "version": "12.2.1",
+    "hash": "sha256-sugP36Hla1GwhxqeDWtTAAeBSmROeaaX0TkF0lyDNGo="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "11.3.15",
-    "hash": "sha256-0up4wo1Mzg6cWCsUTjARFtRYBGrASa9CofEIjqOnEus="
+    "version": "11.3.23",
+    "hash": "sha256-JgV0Zg8f+Hj9bZTmV/zb203/q7fCd4UIPN7fCAZK3Pw="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.0.3",
-    "hash": "sha256-7fn2zQ0E80ZGsyIh9uUzW8Fvv2ONEeVSXoQ4RV3fpwE="
+    "version": "12.2.1",
+    "hash": "sha256-rybohX1rsTD4HJ2E+ajxzLRqrupzbGhpQzRTUXE4QoE="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.0.3",
-    "hash": "sha256-CwF96IP6Mqeiu0GQV7AstoAsx6UI90/vZvlGozeF520="
+    "version": "12.2.1",
+    "hash": "sha256-8tBzJTxn9267xM7nSQ4rBkSsdtikgI6SsX7FvAJ7rzA="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.0.3",
-    "hash": "sha256-ThL5jlSavQ+i03UBh24K7azKLExX2oRQNIadtTXPuEM="
+    "version": "12.2.1",
+    "hash": "sha256-Njc2ebRUO97CCpBZGTdVvVjVmGxRSBDhMHdGHYmeCXo="
   },
   {
     "pname": "Avalonia.Themes.Simple",
-    "version": "11.3.15",
-    "hash": "sha256-D+x2e2hmP5gO4ch8LdahT/ehNB7lGmd7JJnMqyRY+9s="
+    "version": "11.3.23",
+    "hash": "sha256-F1C4CAjXpnvBtl9Sj4uD5b9yQ1Zldad8UbHf0GddBqU="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.0.3",
-    "hash": "sha256-HSBGkH3gOhNk9msnXycElwr5KljASMVNA8hs0gMHMYE="
+    "version": "12.2.1",
+    "hash": "sha256-rGK0l1H+yYCEkb96Vqrti3Z5Eb6i13MB5/K/7ZnOZpk="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.0.3",
-    "hash": "sha256-iw21g4HzFE74o8HcqAXOCWbqxjCTxAwwsZPiU7ymB2c="
+    "version": "12.2.1",
+    "hash": "sha256-MQVgq2eprf15dTweJzKl4Skl5h24oNJeBGPBCXfNXDE="
   },
   {
     "pname": "CommunityToolkit.Mvvm",
@@ -151,93 +151,93 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.4",
-    "hash": "sha256-hd13T4Z9DsF1Sb56bS+SDpWjksJVzb4m/Kp37jaUhkU="
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "10.0.8",
-    "hash": "sha256-3DHjk0Ec+r9iE0F2pknFxgmTurRHLvhjwORKSOszVlY="
+    "version": "10.0.15",
+    "hash": "sha256-VkeQmBIbfQ/rL+0RvsR0a5rkrhQQYB7LSpVMC4n5N8M="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.8",
-    "hash": "sha256-NvDbNeCIHHslXfHtoyxedtJ8BYcSjsvmKz0rc0jNhN0="
+    "version": "10.0.15",
+    "hash": "sha256-uCkN9EleygFbz+2KXI/gUY3wSEzs6sTB6Kg5YoEe+K4="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-vgjR3wT9QvR4LYgy4BaeIQlajW7KWhLAwHgXsyNxioc="
+    "version": "10.0.15",
+    "hash": "sha256-acApi+wqAxIjaWYw7yJEZNWHITACPyKb9X5159QiQoQ="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.8",
-    "hash": "sha256-R2rH/R7Us1vbH4JWKvj364HKYXEe2b+7jXcI3C1d7v4="
+    "version": "10.0.15",
+    "hash": "sha256-wHUXVh6QaGQHME7IgUB6aoODVN65ykTYebUogDq96kc="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.8",
-    "hash": "sha256-dcvuQ0ga+TI2G6J31aOClH9hejp2/AftSJYNcRI3USo="
+    "version": "10.0.15",
+    "hash": "sha256-BPJnyfoE/8lXaavf3JY8DeoGGp1H6H2EqKlvHwMB5CE="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite",
-    "version": "10.0.8",
-    "hash": "sha256-mx+2hznxLbzHW8nKhQZl1ISJUBSm1DJ8PA+nOi+Ddkc="
+    "version": "10.0.15",
+    "hash": "sha256-xvqb98QTbi9Zze1x7aqPI0KOzzcDw/7lOHWHtbAc9z4="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "10.0.8",
-    "hash": "sha256-fG7rIm2ywP5IyJfylNm2szLmZ3e8Of3T/ZdpLXOJG8k="
+    "version": "10.0.15",
+    "hash": "sha256-7HL4sYgqu4AXxzwz6ZvJfFjqujagsBwzrhJcKr9cQUY="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-xn2gR3NHo4+XBZIqrHXo8QlYI7AnhA51gtlgSqrPpQ0="
+    "version": "10.0.15",
+    "hash": "sha256-qENGEykyG7eP45gv2AI2heR+B7oj84uvdnOCPkvmmxY="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.8",
-    "hash": "sha256-41uLtpgrA7S9WF3sIR9JVi90Kmmf6iy8mjmNTD9MQkU="
+    "version": "10.0.15",
+    "hash": "sha256-sD7sGBbMZN5g/1CLb6fDG7XZ2eA53JK9sO2ldtAjMd0="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-M0coNqsIolazd8E0jU8uf43X7Yw5Nf3+sXZQXX/xhq8="
+    "version": "10.0.15",
+    "hash": "sha256-641Ah2yscfzSE+Um6rGbxPKuRq5rdVI7N3bns4c6Rq4="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.8",
-    "hash": "sha256-eKex/vpm5A4o2WV6sJyjqKPydWhekJFO6wrH0V7RyBY="
+    "version": "10.0.15",
+    "hash": "sha256-2rEiL9H3hUhp7QxzAvhUVsMzNwEVIjq4IksvXSv7Yhg="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-HV30fu+lF/GYkeVP+Yq/EU1FzgdMqwqlepCpvxUgugE="
+    "version": "10.0.15",
+    "hash": "sha256-AZITXEyM9A9ih8ZOSC4NDA5e4ok64WJOefkcA057BuI="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.8",
-    "hash": "sha256-YX986Og+47sJnNonmoZCqa54HCaZhJ8fJl45qeRaaUQ="
+    "version": "10.0.15",
+    "hash": "sha256-LfBdgu4u7ipcqmrxrUxj5ucXIv0rNC6mmIeecf4xgFE="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.8",
-    "hash": "sha256-wcnZWJDQGe6iTd7SIvcbyZLO+Lyc3zCKWlYYP8ovA44="
+    "version": "10.0.15",
+    "hash": "sha256-NSSLSqMBermOw7x+9jq0Apx+ogj9WDPcfW7AG3jwfwQ="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-VruWNhGycjxU2+BxiE++Aw2Tzv50lARcslDp66ImCDE="
+    "version": "10.0.15",
+    "hash": "sha256-5PiX8pTq8xgnb25dFvvVufxUZdmwiAB0Fr7vlAYvCYs="
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.8",
-    "hash": "sha256-KHcgAMsOPgjK0ly34mAt3/1hPA4XDSltXUNrEjSNnh8="
+    "version": "10.0.15",
+    "hash": "sha256-8Jh+A5CVAEALbpFtrv7Fse/pNKJuxr9fBgqRjVa0+mM="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.8",
-    "hash": "sha256-LJFzI1nODfakvP3owQn8xwVKliRxIYs6nl19xAbxKOc="
+    "version": "10.0.15",
+    "hash": "sha256-W+EzkWgBumLOA93pNnt6iOC+v5n4RLWY/SK09vNg9sU="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -266,88 +266,88 @@
   },
   {
     "pname": "Sentry",
-    "version": "6.5.0",
-    "hash": "sha256-5wp9p7Wnvl/lxl+2CeOhxJweq4MYrTf0F0L+pRhbttA="
+    "version": "7.1.0",
+    "hash": "sha256-RvXU5ytsBrTtk9xf7ry/Hc8qvcCK+lbaa8Ydd7LPFN4="
   },
   {
     "pname": "Sentry.Serilog",
-    "version": "6.5.0",
-    "hash": "sha256-IyQoOMywfHVEOGWy8nFFwnR5ACZfw6ynvli1h3WDNu0="
+    "version": "7.1.0",
+    "hash": "sha256-OcMEoWwU0box5AiG0F1MfBobcrr4mTSfRBYP4fWXBqM="
   },
   {
     "pname": "Serilog",
-    "version": "4.3.1",
-    "hash": "sha256-TY+GaQYnyDfOGl0gi67xDyUMOuV/mjz8BU66/UsmStI="
+    "version": "4.4.2",
+    "hash": "sha256-PRJF4Cs+BwjuNDGCATXFXcnFv5Dk2fBh8E+q2eQ/4l0="
   },
   {
     "pname": "Serilog.Expressions",
-    "version": "5.0.0",
-    "hash": "sha256-xpAT8U0pzTvRGa/qBd2M3YOQDD1xgAHCMVN9NEz0L4E="
+    "version": "5.1.1",
+    "hash": "sha256-HcMlMlZHgDE+hzyn41cLdq7eNibl+ZCWTge8jtbIkig="
   },
   {
     "pname": "Serilog.Sinks.Console",
-    "version": "6.1.1",
-    "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
+    "version": "6.1.2",
+    "hash": "sha256-QtfqyMogfT8fF4qFNZk3BP8wTqps181WmRlz4G1joR4="
   },
   {
     "pname": "Serilog.Sinks.File",
-    "version": "7.0.0",
-    "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
+    "version": "8.0.0",
+    "hash": "sha256-5O5eKLCH3AUBK9B0C4fRBEgbUjFFKSKQw7mQbzQaETs="
   },
   {
     "pname": "SharpCompress",
-    "version": "0.48.1",
-    "hash": "sha256-Y1lH1TrxBua3Ux6trRUQGeSfYjE3qld6TQDz/ABy6Ws="
+    "version": "0.50.12",
+    "hash": "sha256-08c8h2kA+WCyl/a/0kTlI5xfh2lGXT9vvekcdzmDn0M="
   },
   {
     "pname": "SkiaSharp",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-yUHsoau6WVQkzYV5UVnKcgpABiapa9aoTDd1pw/J5r8="
+    "version": "3.119.4",
+    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-jcf0FhUgOzxpJ4ENn1q5uPe8dT+kXl0/yUWJs+hDYNA="
+    "version": "3.119.4",
+    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-olbqFOHmkiCdlnXHU4l1lTb04yAPn21CvLNMP4AGncs="
+    "version": "3.119.4",
+    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
   },
   {
     "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-R+67ADA6luDa9b7xvsE4PSL6GWwQTaNYzw2WYou/ofQ="
+    "version": "3.119.4",
+    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-Sd+KnMezIKbc4OLklHsfeM7EVZERtmawWuSCoaySteM="
+    "version": "3.119.4",
+    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.11",
-    "hash": "sha256-kWRapMTVEfcc0DxnI9Ai1+RwAAcR2+HUu+WF+OeLJCs="
+    "version": "2.1.13",
+    "hash": "sha256-iaIW+AWdCcq8tFq3WsLxgLczMjwn1Bz5qYHcX1tcbA8="
   },
   {
     "pname": "SQLitePCLRaw.core",
-    "version": "2.1.11",
-    "hash": "sha256-s/fxEoYlNf9c2C4HZueMzPCBvpiViDVlSpg7epB0GXY="
+    "version": "2.1.13",
+    "hash": "sha256-2T1ferP4ZMR3IqLZAEjDGhqsdD4VPYe59KB1ie4vna8="
   },
   {
     "pname": "SQLitePCLRaw.lib.e_sqlite3",
-    "version": "2.1.11",
-    "hash": "sha256-ZmffbHNgnLUdsPbikilEAihxXl1MedIBQ1Xzt9226Bw="
+    "version": "2.1.13",
+    "hash": "sha256-0H0TtHeRI8+lazNItQTVeiq2/BDHZPtuLJ14eYfjkgE="
   },
   {
     "pname": "SQLitePCLRaw.provider.e_sqlite3",
-    "version": "2.1.11",
-    "hash": "sha256-LdfV325AmYgBOwmwP7MNZxMJZkNO6bwrHvB6C5SyItA="
+    "version": "2.1.13",
+    "hash": "sha256-UT7yul0BwU0egDLZ0sosiYXffsfTUfDkCRdHYRSsH5w="
   },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.92.0",
-    "hash": "sha256-WZSB9eqSOIzsBfnpOJDIIopIhNxAH+UcZuD6W94PIN4="
+    "version": "0.94.1",
+    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
   },
   {
     "pname": "Unosquare.Swan.Lite",
@@ -356,7 +356,7 @@
   },
   {
     "pname": "ValveKeyValue",
-    "version": "0.20.0.417",
-    "hash": "sha256-CmnexfgjFT4aLeSXargNyIJlRDFh6lyPW4Kx+m68nzk="
+    "version": "0.80.0.542",
+    "hash": "sha256-wVskhRYuRhUh/BCbWaq0xzEAAmRqfrwlGBqOCks6XK0="
   }
 ]
diff --git a/pkgs/by-name/vr/vrcvideocacher/package.nix b/pkgs/by-name/vr/vrcvideocacher/package.nix
index 4474bea5fc9b..b210617686f5 100644
--- a/pkgs/by-name/vr/vrcvideocacher/package.nix
+++ b/pkgs/by-name/vr/vrcvideocacher/package.nix
@@ -15,13 +15,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "vrcvideocacher";
-  version = "2026.5.2";
+  version = "2026.12.13";
 
   src = fetchFromGitHub {
     owner = "EllyVR";
     repo = "VRCVideoCacher";
     tag = finalAttrs.version;
-    hash = "sha256-rabx93WBYnVPAQHndNkz+lN45S8lWufoMQ6s50gW+rY=";
+    hash = "sha256-/EE/IbC6d/MgG8eyLQ+f6UPQbMCy0pG/zhg6z1W5Eo4=";
   };
 
   __structuredAttrs = true;
