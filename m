From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.8.1 -> 3.9
Date: Wed, 23 May 2018 08:07:47 +0000
Message-ID: <40975.c391258838@nixpkgs.nixlore.dev>
In-Reply-To: <40975@nixpkgs.nixlore.dev>
References: <40975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40975#issuecomment-391258838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40975&attempt_id=2d498266-7864-459d-927a-fb3b3d34fe42)

Attempted: criu

Partial log (click to expand)
```
shrinking /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/lib/libcompel.so.1.0
shrinking /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/bin/compel
shrinking /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/sbin/criu
gzipping man pages under /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/lib  /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/libexec  /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/bin  /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/sbin
patching script interpreter paths in /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9
/nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/libexec/criu/scripts/systemd-autofs-restart.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9...
moving /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/sbin/* to /nix/store/31grlhm7igrgi29fhmndki41a8f87cvs-criu-3.9/bin
```
