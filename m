From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: use tested version when `doCheckByDefault` is set
Date: Tue, 24 Jul 2018 03:05:39 +0000
Message-ID: <43702.c407265709@nixpkgs.nixlore.dev>
In-Reply-To: <43702@nixpkgs.nixlore.dev>
References: <43702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43702#issuecomment-407265709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43702&attempt_id=c9bdd4a6-fcf3-4c03-981a-d9ee01b3bd9f)

Attempted: glib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1dqvny6h55ifl5dkam6lg8rw1aah6hwl-glib-2.56.0-dev/lib  /nix/store/1dqvny6h55ifl5dkam6lg8rw1aah6hwl-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/1dqvny6h55ifl5dkam6lg8rw1aah6hwl-glib-2.56.0-dev
/nix/store/1dqvny6h55ifl5dkam6lg8rw1aah6hwl-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/fhi9bc7lrin07sbcwxz2j18q3aqqsrxp-bash-4.4-p23/bin/sh"
/nix/store/1dqvny6h55ifl5dkam6lg8rw1aah6hwl-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/y191p8q4z6bx2iy2zy4hcma7zs28g0f1-python-2.7.15/bin/python" to "/nix/store/y191p8q4z6bx2iy2zy4hcma7zs28g0f1-python-2.7.15/bin/python"
checking for references to /build in /nix/store/1dqvny6h55ifl5dkam6lg8rw1aah6hwl-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/sxkd5cpjhddmv57f66yrcz2inhrx811f-glib-2.56.0-devdoc
strip is /nix/store/q46yyr9dcz9i9rdgn93x227qxrhym4id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sxkd5cpjhddmv57f66yrcz2inhrx811f-glib-2.56.0-devdoc
checking for references to /build in /nix/store/sxkd5cpjhddmv57f66yrcz2inhrx811f-glib-2.56.0-devdoc...
/nix/store/pkh3dhndsdvsfaqxyz4krwrkhwcnsy3n-glib-2.56.0
```
