From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails to find Vulkan or OpenGL libraries
Date: Wed, 18 Sep 2019 17:53:32 +0000
Message-ID: <69037.c532794826@nixpkgs.nixlore.dev>
In-Reply-To: <69037@nixpkgs.nixlore.dev>
References: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037#issuecomment-532794826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also see same error in build.
```
adding package /nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib
adding package /nix/store/a2r7djbavfcyvx33hk85d8921qlyq44r-nss-3.46
adding package /nix/store/212wi3g5in2p5p3lgpi6zbh9lyd332j2-nspr-4.21
adding package /nix/store/ynmrvr48grbwcr9nhv80indfndzwyg4r-libxcb-1.13.1
adding package /nix/store/6v1c4xrvhrif6nxbxqxk7i4vxxx10xg1-steam-runtime-2016-08-13
building '/nix/store/maryvbmp01ki70ng3adyvr98bsw57186-steam-usr-target.drv'...
/nix/store/hljwhpqjhpy5327zfmzjjh8xyly3hiy2-glibc-2.27-bin/bin/ldconfig: Can't open cache file /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/etc/ld.so.cache
: No such file or directory
2019-09-18 17:40:27,815: Failed to get libraries from ldconfig: Command '['/nix/store/hljwhpqjhpy5327zfmzjjh8xyly3hiy2-glibc-2.27-bin/bin/ldconfig', '-p']' returned non-zero exit status 1.
2019-09-18 17:40:27,815: No GPU available on this system!
collision between `/nix/store/m6w2sl077racj2swq7f0ndw3p2ilr0r5-glibc-multi-2.27/lib/locale/locale-archive' and `/nix/store/6nhgxkdwhfksiv7hrzh8iqbsa10nay54-glibc-locales-2.27/lib/locale/locale-archive'
collision between `/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib/lib/libgcc_s.so.1' and `/nix/store/m6w2sl077racj2swq7f0ndw3p2ilr0r5-glibc-multi-2.27/lib/libgcc_s.so.1'
collision between `/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib/lib/libgcc_s.so' and `/nix/store/m6w2sl077racj2swq7f0ndw3p2ilr0r5-glibc-multi-2.27/lib/libgcc_s.so'
collision between `/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib/lib64/libgcc_s.so.1' and `/nix/store/m6w2sl077racj2swq7f0ndw3p2ilr0r5-glibc-multi-2.27/lib64/libgcc_s.so.1'
collision between `/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib/lib64/libgcc_s.so' and `/nix/store/m6w2sl077racj2swq7f0ndw3p2ilr0r5-glibc-multi-2.27/lib64/libgcc_s.so'
/build/source/lutris/util/display.py:7: PyGIWarning: Gdk was imported without specifying a version first. Use gi.require_version('Gdk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gdk, GnomeDesktop, GLib
/build/source/lutris/util/display.py:7: PyGIWarning: GnomeDesktop was imported without specifying a version first. Use gi.require_version('GnomeDesktop', '3.0') before import to ensure that the right version gets loaded.
```
