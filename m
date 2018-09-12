From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: add $dev output
Date: Wed, 12 Sep 2018 06:58:26 +0000
Message-ID: <46558.c420534519@nixpkgs.nixlore.dev>
In-Reply-To: <46558@nixpkgs.nixlore.dev>
References: <46558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46558#issuecomment-420534519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46558&attempt_id=d8044441-cfc2-4ab8-935c-99fa4076b85e)

Attempted: iproute

Partial log (click to expand)
```
strip is /nix/store/rf59n87kcrrnrnw3l3s94q879m8vaspm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pq6qdh4cgfl9fsh2sz45vgng213wmlgz-iproute2-4.18.0/lib  /nix/store/pq6qdh4cgfl9fsh2sz45vgng213wmlgz-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/pq6qdh4cgfl9fsh2sz45vgng213wmlgz-iproute2-4.18.0
checking for references to /build in /nix/store/pq6qdh4cgfl9fsh2sz45vgng213wmlgz-iproute2-4.18.0...
moving /nix/store/pq6qdh4cgfl9fsh2sz45vgng213wmlgz-iproute2-4.18.0/sbin/* to /nix/store/pq6qdh4cgfl9fsh2sz45vgng213wmlgz-iproute2-4.18.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xgk6jawl1bk1x972kaiawl10gqs70ra2-iproute2-4.18.0-dev
strip is /nix/store/rf59n87kcrrnrnw3l3s94q879m8vaspm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xgk6jawl1bk1x972kaiawl10gqs70ra2-iproute2-4.18.0-dev
checking for references to /build in /nix/store/xgk6jawl1bk1x972kaiawl10gqs70ra2-iproute2-4.18.0-dev...
/nix/store/pq6qdh4cgfl9fsh2sz45vgng213wmlgz-iproute2-4.18.0
```
