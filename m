From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spleen: 1.6.0 -> 1.7.0
Date: Sun, 16 Feb 2020 13:27:05 +0000
Message-ID: <80240.r359403630@nixpkgs.nixlore.dev>
In-Reply-To: <80240@nixpkgs.nixlore.dev>
References: <80240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80240#pullrequestreview-359403630
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff of the derivation files. Looks like they split up the otf into the multiple sizes, like the other ones:

```diff
--- spleen-1.6.0        2020-02-16 14:25:43.892442352 +0100
+++ spleen-1.7.0        2020-02-16 14:26:04.414768610 +0100
@@ -11,15 +11,19 @@
             ├── fonts.alias
             ├── fonts.dir
             ├── spleen-12x24.bdf
+            ├── spleen-12x24.otf
             ├── spleen-12x24.pcf
             ├── spleen-16x32.bdf
+            ├── spleen-16x32.otf
             ├── spleen-16x32.pcf
             ├── spleen-32x64.bdf
+            ├── spleen-32x64.otf
             ├── spleen-32x64.pcf
             ├── spleen-5x8.bdf
             ├── spleen-5x8.pcf
             ├── spleen-8x16.bdf
-            ├── spleen.otf
+            ├── spleen-8x16.otf
             └── spleen-8x16.pcf
 
-4 directories, 18 files
+4 directories, 21 files

```

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
