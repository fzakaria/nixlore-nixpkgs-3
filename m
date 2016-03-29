From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] gnome3.20: init at 3.20.0
Date: Tue, 29 Mar 2016 11:49:27 +0000
Message-ID: <14290.c202847194@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290#issuecomment-202847194
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman what do you think about adding that to `all-packages.nix`:

``` diff

+  webkitgtk_gtk3_20 = callPackage ../development/libraries/webkitgtk {
+    harfbuzz = harfbuzz-icu;
+    gst-plugins-base = gst_all_1.gst-plugins-base;
+    gtk3 = gtk3_20;
+  };
+
```
