From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome=5Fmplayer:_1.0.4_=E2=86=92_1.0.9?=
Date: Tue, 02 Jan 2018 08:19:08 +0000
Message-ID: <33314.r86092798@nixpkgs.nixlore.dev>
In-Reply-To: <33314@nixpkgs.nixlore.dev>
References: <33314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33314#pullrequestreview-86092798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libvo/gl_common.c:1498:8: note: 'conv_texs' was declared here
   char conv_texs[1];
        ^~~~~~~~~
builder for '/nix/store/kciq05cv7vhhj0rxvrizif11nf3mrg8n-mplayer-1.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/461553bl7kvbr7k8n653fiykqghmwbd5-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xlmvap6aqi8b3q7xj52cf6cwv7k49qs3-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mimxvk653g67bhw96zs9sz2qg74j7dp4-gmtk-1.0.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x3vi1cv7r28sj7jfqcd2cabmdjrl16hw-gnome-mplayer-1.0.9.drv': 2 dependencies couldn't be built
error: build of '/nix/store/x3vi1cv7r28sj7jfqcd2cabmdjrl16hw-gnome-mplayer-1.0.9.drv' failed
```
