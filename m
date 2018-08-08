From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.17 -> 0.02.18
Date: Wed, 08 Aug 2018 21:29:30 +0000
Message-ID: <44728.c411558712@nixpkgs.nixlore.dev>
In-Reply-To: <44728@nixpkgs.nixlore.dev>
References: <44728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44728#issuecomment-411558712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44728&attempt_id=cb8a303f-6485-4804-8092-a5a71de6ace7)

Attempted: powerstat

Partial log (click to expand)
```
cp powerstat.8.gz /nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18
shrinking /nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18/bin/powerstat
gzipping man pages under /nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18/bin
patching script interpreter paths in /nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18
checking for references to /build in /nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18...
/nix/store/fjhmynld6524h2q3jqqnwwm2n5qq59xh-powerstat-0.02.18
```
