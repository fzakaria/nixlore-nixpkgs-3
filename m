From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sat, 12 May 2018 20:20:45 +0000
Message-ID: <40407.c388580450@nixpkgs.nixlore.dev>
In-Reply-To: <40407@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#issuecomment-388580450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40407&attempt_id=5bda632b-d878-4383-abc3-dff9d5c29675)

Attempted: xorg.xorgserver

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-xorg-server-1.18.4.drv-0/xorg-server-1.18.4'
make[1]: Leaving directory '/private/tmp/nix-build-xorg-server-1.18.4.drv-0/xorg-server-1.18.4'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/7k47c7qgxijz0cxx8kzjlqvfryqrqlrk-xorg-server-1.18.4/share/man/
strip is /nix/store/8v9y23q86l8y6kip8110m0d3343ar3al-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7k47c7qgxijz0cxx8kzjlqvfryqrqlrk-xorg-server-1.18.4/lib  /nix/store/7k47c7qgxijz0cxx8kzjlqvfryqrqlrk-xorg-server-1.18.4/bin
patching script interpreter paths in /nix/store/7k47c7qgxijz0cxx8kzjlqvfryqrqlrk-xorg-server-1.18.4
/nix/store/7k47c7qgxijz0cxx8kzjlqvfryqrqlrk-xorg-server-1.18.4/Applications/XQuartz.app/Contents/MacOS/X11: interpreter directive changed from "/bin/bash" to "/nix/store/i2wr98av5x68cif4z9zzkq37i5ji74dq-bash-4.4-p12/bin/bash"
/nix/store/7k47c7qgxijz0cxx8kzjlqvfryqrqlrk-xorg-server-1.18.4
```
