From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: wrap `XDG_DATA_DIRS` with `hicolor-icon-theme`
Date: Thu, 03 May 2018 09:46:45 +0000
Message-ID: <39913.c386243039@nixpkgs.nixlore.dev>
In-Reply-To: <39913@nixpkgs.nixlore.dev>
References: <39913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39913#issuecomment-386243039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39913&attempt_id=30e3a2d0-18ea-4bd1-9cb1-6da10a9d4012)

Attempted: shutter

Partial log (click to expand)
```
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/share/shutter/resources/system/plugins/shell/sptrim/sptrim: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/share/shutter/resources/system/plugins/shell/sptornedpaper/sptornedpaper: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/share/shutter/resources/system/plugins/shell/spgrayscale/spgrayscale: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/share/shutter/resources/system/plugins/shell/spsoftedges/spsoftedges: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/share/shutter/resources/system/plugins/shell/spsunk/spsunk: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/share/shutter/resources/system/plugins/shell/spoffset/spoffset: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/share/shutter/resources/system/plugins/shell/spraise/spraise: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94/bin/.shutter-wrapped: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94...
/nix/store/jj6xv21s1z2x8nr6q660jd8gkhm29bd2-shutter-0.94
```
