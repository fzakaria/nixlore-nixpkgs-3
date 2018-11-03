From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: init at unstable-2018-10-27
Date: Sat, 03 Nov 2018 11:20:41 +0000
Message-ID: <48496.c435580083@nixpkgs.nixlore.dev>
In-Reply-To: <48496@nixpkgs.nixlore.dev>
References: <48496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48496#issuecomment-435580083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48496&attempt_id=196621ab-fec3-42c5-8d66-8491a68a992a)

Attempted: linuxPackages_4_19.bpftrace

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27/man to /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27
shrinking /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27/bin/bpftrace
gzipping man pages under /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27/bin
patching script interpreter paths in /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27
checking for references to /build in /nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27...
/nix/store/shx56av3zpyl97i6drh1y4nzjj2yzi9a-bpftrace-unstable-2018-10-27
```
