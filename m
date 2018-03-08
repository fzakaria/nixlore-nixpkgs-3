From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 4.6.7 -> 2018
Date: Thu, 08 Mar 2018 23:41:12 +0000
Message-ID: <36582.c371663536@nixpkgs.nixlore.dev>
In-Reply-To: <36582@nixpkgs.nixlore.dev>
References: <36582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36582#issuecomment-371663536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36582&attempt_id=8837a6fe-55fc-42cb-bf3b-2758ed0a5a7d)

Partial log (click to expand)
```
-- Installing: /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018
shrinking /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018/lib/libgromacs.so.3.0.0
shrinking /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018/bin/gmx
gzipping man pages under /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018/lib  /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018/bin
patching script interpreter paths in /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018
checking for references to /build in /nix/store/83zh6xyhx0yk9wiga7j55j7lv5gzfrrz-gromacs-2018...
```
