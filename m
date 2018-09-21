From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: 3.7.16 -> 3.7.17
Date: Fri, 21 Sep 2018 06:06:16 +0000
Message-ID: <47090.c423423633@nixpkgs.nixlore.dev>
In-Reply-To: <47090@nixpkgs.nixlore.dev>
References: <47090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47090#issuecomment-423423633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47090&attempt_id=c28674db-c7e5-4579-af1b-f164c87821e8)

Attempted: sleuthkit

Partial log (click to expand)
```
gzipping man pages under /nix/store/zhp99cnrrmmblrdqz79nwz7gr9wg87vn-sleuthkit-4.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhp99cnrrmmblrdqz79nwz7gr9wg87vn-sleuthkit-4.6.2/lib  /nix/store/zhp99cnrrmmblrdqz79nwz7gr9wg87vn-sleuthkit-4.6.2/bin
patching script interpreter paths in /nix/store/zhp99cnrrmmblrdqz79nwz7gr9wg87vn-sleuthkit-4.6.2
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/zhp99cnrrmmblrdqz79nwz7gr9wg87vn-sleuthkit-4.6.2...
/nix/store/zhp99cnrrmmblrdqz79nwz7gr9wg87vn-sleuthkit-4.6.2
```
