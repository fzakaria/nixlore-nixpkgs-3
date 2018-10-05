From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.4 -> 2.16.5 (CVE-2018-17456)
Date: Fri, 05 Oct 2018 19:35:27 +0000
Message-ID: <47926.c427476214@nixpkgs.nixlore.dev>
In-Reply-To: <47926@nixpkgs.nixlore.dev>
References: <47926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47926#issuecomment-427476214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47926&attempt_id=4d547b2c-20df-4258-985c-f18ecafda60a)

Attempted: git

Partial log (click to expand)
```
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/share/git/contrib/fast-import/import-tars.perl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/l6qc2aa8vf6sxpmi7cw28nrihhmmmvp5-perl-5.24.3/bin/perl"
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/share/git/contrib/fast-import/git-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/share/git/contrib/buildsystems/engine.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/l6qc2aa8vf6sxpmi7cw28nrihhmmmvp5-perl-5.24.3/bin/perl -w"
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/share/git/contrib/buildsystems/parse.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/l6qc2aa8vf6sxpmi7cw28nrihhmmmvp5-perl-5.24.3/bin/perl -w"
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/share/git/contrib/buildsystems/generate: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/l6qc2aa8vf6sxpmi7cw28nrihhmmmvp5-perl-5.24.3/bin/perl -w"
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/share/git-core/templates/hooks/fsmonitor-watchman.sample: interpreter directive changed from "/usr/bin/perl" to "/nix/store/l6qc2aa8vf6sxpmi7cw28nrihhmmmvp5-perl-5.24.3/bin/perl"
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/libexec/git-core/git-gui--askpass: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5/libexec/git-core/git-subtree: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5...
/nix/store/3ni1gjg15klcc8x52x71ip5jx9blj5zx-git-2.16.5
```
