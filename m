From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.1 -> 2018.2
Date: Sun, 22 Jul 2018 04:05:54 +0000
Message-ID: <43952.c406839554@nixpkgs.nixlore.dev>
In-Reply-To: <43952@nixpkgs.nixlore.dev>
References: <43952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43952#issuecomment-406839554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43952&attempt_id=1dcacfdc-90cb-42fa-8d34-f99e601a2a19)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2
shrinking /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2/sbin/batctl
gzipping man pages under /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2/sbin
patching script interpreter paths in /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2
checking for references to /build in /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2...
moving /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2/sbin/* to /nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2/bin
/nix/store/6jwhr8bwf0y6hxxb0iyf1z0s3qpv6ir0-batctl-2018.2
```
