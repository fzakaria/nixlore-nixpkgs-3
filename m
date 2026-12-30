From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subtitleedit: 5.4.0 -> 5.5.0
Date: Wed, 30 Dec 2026 09:00:24 +0000
Message-ID: <609345.patch.0958e4ea9b46@nixpkgs.nixlore.dev>
In-Reply-To: <609345@nixpkgs.nixlore.dev>
References: <609345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609345/commits/0958e4ea9b469838f265f491a671d9d2ee5d1feb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subtitleedit/deps.json   | 134 +++++++++++------------
 pkgs/by-name/su/subtitleedit/package.nix |   4 +-
 2 files changed, 69 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/su/subtitleedit/deps.json b/pkgs/by-name/su/subtitleedit/deps.json
index cddcbfcbca42..aa707952d223 100644
--- a/pkgs/by-name/su/subtitleedit/deps.json
+++ b/pkgs/by-name/su/subtitleedit/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Avalonia",
-    "version": "12.1.5",
-    "hash": "sha256-PdMHkX1RQQZscS6OtCISf/6xe4z+hP/BUEmKPvMD8BU="
+    "version": "12.2.2",
+    "hash": "sha256-DBYh3iWVyDBt2hhUvrhGjdEkVqArHwa580A8t0xSufA="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -11,48 +11,48 @@
   },
   {
     "pname": "Avalonia.BuildServices",
-    "version": "11.3.2",
-    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.1.5",
-    "hash": "sha256-MZw2pxoBqscwVvjJqNi5xcA8eS8BAZBJ2/Q+sfCyvYY="
+    "version": "12.2.2",
+    "hash": "sha256-7BAqTyvAgig7FqIHqH+e/BUolzc+UGl2Ji6Ge/s0am4="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "12.1.5",
-    "hash": "sha256-mapwZnbxPdo+/yrF+4om+cWMUQtsogOX6I3I01sX2Do="
+    "version": "12.2.2",
+    "hash": "sha256-ZSBg8anU34tY6HS0GDovoiB5+3j+PUz+xgKje6BynJI="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.5",
-    "hash": "sha256-wqBU8t7+WkjWfmGf6iVCSu4MYPTO3JU44KpQiIBwATs="
+    "version": "12.2.2",
+    "hash": "sha256-jvpIxAO8TWxt9eSHBHzdWMJJGJqUfsrzNIQB4ol8GXc="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.5",
-    "hash": "sha256-RFn/83HxFam++51qwDfXSGsyvVKC6cssfke11mokaic="
+    "version": "12.2.2",
+    "hash": "sha256-QMWPrZCg3QUCddgSTwwx4Jq+2M3MBcljMrQhtD5dcx8="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.5",
-    "hash": "sha256-mejcypVHxLm7gEuTk7jt/NWw/Ay4kZqhkmo3Zc4CPAA="
+    "version": "12.2.2",
+    "hash": "sha256-4J4a6l73h5waq4vTGscc5TP//Ff7q5gMbAn3Pu/1yI4="
   },
   {
     "pname": "Avalonia.Markup.Declarative",
-    "version": "12.1.1",
-    "hash": "sha256-w+Wa7LErfIhJ59dFO1S0Ius6EW6giH9aeSW59pHNP2c="
+    "version": "12.2.0",
+    "hash": "sha256-zD7jOZM4cxPfSAOBgWqGhwk99bKLyrl/n8MopWTVplA="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.1.5",
-    "hash": "sha256-iqHdV5H+4SdgfgksVDmSYY9FtEaVJi8AU74PNvtYnq8="
+    "version": "12.2.2",
+    "hash": "sha256-s1y6qIKGteQdR6E1ridcM/OFZ8o7P9+YLuKr63hytww="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.5",
-    "hash": "sha256-Xu2ws+Vyp9wFczQr/YNGtbxtILB6jJh/ZB7kqmuXPOw="
+    "version": "12.2.2",
+    "hash": "sha256-AeJ1RJPEiGTl46HIvERd+A5MMsso0T91TOc2L0LgxfE="
   },
   {
     "pname": "Avalonia.Skia",
@@ -61,23 +61,23 @@
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.5",
-    "hash": "sha256-H2P/gMPq0/jZznAnRTezow46t3hramnWieDm0AR+/PE="
+    "version": "12.2.2",
+    "hash": "sha256-hKujOMJDyERG6zcRv5wgp3qzQHLAyOIoiZUsKfh2JzE="
   },
   {
-    "pname": "Avalonia.Themes.Fluent",
-    "version": "12.1.5",
-    "hash": "sha256-OuQmlLjvsUXJBfqYpyyTqmCnFFAu8ydLSLnN608EDxw="
+    "pname": "Avalonia.Themes.Fluent2",
+    "version": "12.2.2",
+    "hash": "sha256-y7dymsn7EqvUfv9uHvVev0wEk/XmG9W6pnMi+JgaFV8="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.1.5",
-    "hash": "sha256-TgPLcEFzBCcyruC9mIys9t5sk2qLDK46OZhQNsub0KE="
+    "version": "12.2.2",
+    "hash": "sha256-/KsvdCgQgzD73mEMn+Ac0WH/kfPM9ZiHiFfIgGAswMQ="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.1.5",
-    "hash": "sha256-1TOib6DPT5i3iTL0Db33dEGdEH/1FV/fN6K6Dk3sjD0="
+    "version": "12.2.2",
+    "hash": "sha256-Ex77uW7KpjajlS54/4vsIrL7pZPfKbmxKUPwPZp4NFQ="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -216,8 +216,8 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.6",
-    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
@@ -226,53 +226,53 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-SuiQfNT9vAPnOJXZ3TZAVgBdDrziF/Yn6VDRarIq/Co="
+    "version": "11.0.1",
+    "hash": "sha256-xr3LHVxMCaOTxrn4R951GAuDbl/vgVo4CdB4fNXBVxk="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-XwJOJAwY9VuLtyWg1IoJxUPc/XW1+L6O8zXdQZXXCvg="
+    "version": "11.0.1",
+    "hash": "sha256-pdQPEZdarggOmd/QtVx3FtC/WnPXlDH0wYAraW2xZ5g="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-mMUHQu1Lswd2amDxfbPgFJ/fj/lCqQqVHVtA5LWlbq8="
+    "version": "11.0.1",
+    "hash": "sha256-uar9anjbQmV6MCCJMkBCkIZw13yLN1YDAVon7jYwzDk="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-aGVY5Q+X76yT6KXVzodoxBq9O0ty73T6lf7H/kM6N1o="
+    "version": "11.0.1",
+    "hash": "sha256-4HZbSrFdwkcVsAnoKHtzu/lfrquEm5QB7/R1lNiA7uk="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-CpzFLulc41lKiakWIeZOz700AwD/DS3cH4TrCWBl/rU="
+    "version": "11.0.1",
+    "hash": "sha256-qGL36lEnwNe/gv008CylobIkatpuwYd7pFAbHqnJgr4="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-tySvkmvgDCOQqQsZRUe/wYzM1xCeGJHbzwSyBo4OM2c="
+    "version": "11.0.1",
+    "hash": "sha256-vAdN9QU9I+SF3c8muAE5KP0l/gerOr6f+JCVuBzcUyg="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-kbWOjturkRvSSdqoAVNO/E6HtL50mOFsdubmXXnpQtg="
+    "version": "11.0.1",
+    "hash": "sha256-6XFaxdsKjCk570U4XTzXLnvU4bixDAT4r6tDyVSJZzw="
   },
   {
     "pname": "Microsoft.Extensions.Http",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-0HgAq6V8HVBqX6cr97vdbLb70i/Cu/I/CsWQ7kZ8O/A="
+    "version": "11.0.1",
+    "hash": "sha256-VeOzu1qOU3+p18YQtdGjhVqqHKxdYuL8fbLZYM8MGjw="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-//k4dtia0uYIn/esfSc08vQ7hWuJJ/FiNgBGCDgzM08="
+    "version": "11.0.1",
+    "hash": "sha256-5zBb2etiXydryfgelMZgtD5UvjRR3UtgAsvZFpvX/+c="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-jLWFDH8Tvt5arBjA8xxrfX4rLdEXvzN82AZ3gpSl1RE="
+    "version": "11.0.1",
+    "hash": "sha256-wPoRE4iDShvdXBs4KT57oYrulIZIyuROt3lKaFxWqlY="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -286,18 +286,18 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-JRlwdMX9wA7ukYWC9veIBp07x01YDVMhnjkxtfjVu2I="
+    "version": "11.0.1",
+    "hash": "sha256-bczdSmR5fLSlwVuIwABfX92YIZm3xZrsBUxHNVtuW6Q="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-tjPmcNT+CTu2ejru/LETfcwyXgjnD4zwL97HWYbC4nU="
+    "version": "11.0.1",
+    "hash": "sha256-VpA9jGr2g09qKGxeq/DTl2/bDrC1BhwqJoGQTRPY6SU="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-PQwoAfZ87itWMIUI4CZpqOGNb8rAAgN6Z4oz3aPI2Ew="
+    "version": "11.0.1",
+    "hash": "sha256-UVOM6OreLiIJ03R9DqK750A4/DqWEPcRatq3Efe2PrQ="
   },
   {
     "pname": "Microsoft.IO.RecyclableMemoryStream",
@@ -316,23 +316,23 @@
   },
   {
     "pname": "Optris.Icons.Avalonia",
-    "version": "12.0.7",
-    "hash": "sha256-JxG3Tzervdm219MPA8wgJL+BHH5OVDuJRGcPepelxak="
+    "version": "12.2.1",
+    "hash": "sha256-7zR9tdZu6Bzk255dCX6g7CgrjX0X/CmecXdXb04jddw="
   },
   {
     "pname": "Optris.Icons.Avalonia.FontAwesome",
-    "version": "12.0.7",
-    "hash": "sha256-BQnHZGo4f+wIng+zyfnB9WmHII/5Jru83V8I0Z08GSc="
+    "version": "12.2.1",
+    "hash": "sha256-eVUeptujwpnsX8mu8VfsjJkUccjFU5qimiWKi1pq75g="
   },
   {
     "pname": "Optris.Icons.Avalonia.MaterialDesign",
-    "version": "12.0.7",
-    "hash": "sha256-5FHaPBmmehUAg/I7aJxxvAJiFmfkX0eTxVKxJJUGMnQ="
+    "version": "12.2.1",
+    "hash": "sha256-dgZiUA6J6jNhfZztUQbI1RWcz1S/S7HdaLj/qXQIAXM="
   },
   {
     "pname": "SharpCompress",
-    "version": "0.50.7",
-    "hash": "sha256-EV9BV3QMZpCwMV096n+pAOnqzNOVtM7oAZwfu/lJI94="
+    "version": "1.0.0",
+    "hash": "sha256-Xz6P2MsTqLmorIYALsJig5Ugoot7/TQNATgx2ENGEvg="
   },
   {
     "pname": "ShimSkiaSharp",
@@ -411,8 +411,8 @@
   },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "11.0.0-rc.3.26522.148",
-    "hash": "sha256-hL0KgcrW7w1O3PKhUoXwHWL2sUQ7NTl1w6J+d4qqdLk="
+    "version": "11.0.1",
+    "hash": "sha256-t+67SMfNB74xVlZuqutOBdqYJnPScLxNDtU5kfceHfU="
   },
   {
     "pname": "System.Management",
diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
index 1ba47d40abb8..2c197df509fb 100644
--- a/pkgs/by-name/su/subtitleedit/package.nix
+++ b/pkgs/by-name/su/subtitleedit/package.nix
@@ -27,13 +27,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "subtitleedit";
-  version = "5.4.0";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "SubtitleEdit";
     repo = "subtitleedit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jaufgTAWcjR3D0y1Z+47iJkYtdfibuWzngLKkRe1z/4=";
+    hash = "sha256-CqQGaq9bfb/B9gyD1NCk7/gMSd4V16/r3Y5zFqtMCjw=";
   };
 
   projectFile = "src/ui/UI.csproj";
