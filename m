From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redoflacs: init at 0.30.20150202
Date: Fri, 28 Sep 2018 15:01:49 +0000
Message-ID: <47483.c425464666@nixpkgs.nixlore.dev>
In-Reply-To: <47483@nixpkgs.nixlore.dev>
References: <47483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47483#issuecomment-425464666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47483&attempt_id=30d8b347-43bb-45c1-8f9a-3fe459f62df1)

Attempted: redoflacs

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kpxrch57vmiidqp3dgl0qlk9a5a40sq7-redoflacs-0.30.20150202
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpxrch57vmiidqp3dgl0qlk9a5a40sq7-redoflacs-0.30.20150202/bin
patching script interpreter paths in /nix/store/kpxrch57vmiidqp3dgl0qlk9a5a40sq7-redoflacs-0.30.20150202
/nix/store/kpxrch57vmiidqp3dgl0qlk9a5a40sq7-redoflacs-0.30.20150202/bin/redoflacs: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kpxrch57vmiidqp3dgl0qlk9a5a40sq7-redoflacs-0.30.20150202...
/nix/store/kpxrch57vmiidqp3dgl0qlk9a5a40sq7-redoflacs-0.30.20150202
```
