From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: more reproducible builds
Date: Fri, 02 Dec 2016 21:23:40 +0000
Message-ID: <20856.c264566165@nixpkgs.nixlore.dev>
In-Reply-To: <20856@nixpkgs.nixlore.dev>
References: <20856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20856#issuecomment-264566165
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel  not sure if it related to my modification
```
nix-shell -A -A qt55.qtsvg

shrinking RPATHs of ELF executables and libraries in /nix/store/ibf6sc12hfkmi7ivv367x2zyk8jf72vy-qtbase-5.5.1-gtk
shrinking /nix/store/ibf6sc12hfkmi7ivv367x2zyk8jf72vy-qtbase-5.5.1-gtk/lib/qt5/plugins/platformthemes/libqgtk2.so
stripping (with flags -S) in /nix/store/ibf6sc12hfkmi7ivv367x2zyk8jf72vy-qtbase-5.5.1-gtk/lib 
patching script interpreter paths in /nix/store/ibf6sc12hfkmi7ivv367x2zyk8jf72vy-qtbase-5.5.1-gtk
WARNING: substitution variables should be valid bash names,
  "configureFlags+" isn't and therefore was skipped; it might be caused
  by multi-line phases in variables - see #14907 for details.
/nix/store/pdfjjz61cwc5zll0vl37fmm6gzffbpk0-qtbase-5.5.1 /tmp/nix-build-qtbase-5.5.1.drv-0/qt-everywhere-opensource-src-5.5.1
/tmp/nix-build-qtbase-5.5.1.drv-0/qt-everywhere-opensource-src-5.5.1
building path(s) ‘/nix/store/zsm24vf7mdbc1dzpdashx766447p5xqy-hook’
mkdir: cannot create directory ‘/nix/store/bx4nc6dsxp3rlwwz915fqyn1w3p5fkj0-qtsvg-5.5.1’: Read-only file system
```

Any idea, what it can mean?
