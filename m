From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smemstat: 0.01.18 -> 0.02.00
Date: Tue, 19 Jun 2018 06:09:52 +0000
Message-ID: <42208.c398285248@nixpkgs.nixlore.dev>
In-Reply-To: <42208@nixpkgs.nixlore.dev>
References: <42208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42208#issuecomment-398285248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42208&attempt_id=c9feaa50-47d6-42cf-b67b-af5d279b010d)

Attempted: smemstat

Partial log (click to expand)
```
cp smemstat.8.gz /nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00
shrinking /nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00/bin/smemstat
gzipping man pages under /nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00/bin
patching script interpreter paths in /nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00
checking for references to /build in /nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00...
/nix/store/6pxr03zrqxy2f6adcns7gmyhj4iycygm-smemstat-0.02.00
```
