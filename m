From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes: 1.2.0 -> 1.16.1
Date: Thu, 29 Mar 2018 18:43:01 +0000
Message-ID: <38061.c377333662@nixpkgs.nixlore.dev>
In-Reply-To: <38061@nixpkgs.nixlore.dev>
References: <38061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38061#issuecomment-377333662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38061&attempt_id=2cba2ccf-3503-49fb-ba94-10dcedce3aa0)

Attempted: pipes

Partial log (click to expand)
```
install: invalid user 'bin'
install: invalid user 'bin'
(cd /usr/local/bin; rm -f pcon; ln -f plis pcon)
/bin/sh: cd: line 1: can't cd to /usr/local/bin: No such file or directory
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ffp2bn8krjy87qd95w04013hwc1d4k3k-pipes-1.16.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ffp2bn8krjy87qd95w04013hwc1d4k3k-pipes-1.16.1
checking for references to /build in /nix/store/ffp2bn8krjy87qd95w04013hwc1d4k3k-pipes-1.16.1...
/nix/store/ffp2bn8krjy87qd95w04013hwc1d4k3k-pipes-1.16.1
```
