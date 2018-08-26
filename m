From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbd: init at 0.8.18
Date: Sun, 26 Aug 2018 10:12:19 +0000
Message-ID: <45623.c416027753@nixpkgs.nixlore.dev>
In-Reply-To: <45623@nixpkgs.nixlore.dev>
References: <45623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45623#issuecomment-416027753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45623&attempt_id=c0d2bb68-627f-4007-bb31-55b862d2644e)

Attempted: xkbd

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/znsisldnxhkd1c181436npjidhxdy7a2-xkbd-0.8.18
shrinking /nix/store/znsisldnxhkd1c181436npjidhxdy7a2-xkbd-0.8.18/bin/xkbd
gzipping man pages under /nix/store/znsisldnxhkd1c181436npjidhxdy7a2-xkbd-0.8.18/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/znsisldnxhkd1c181436npjidhxdy7a2-xkbd-0.8.18/bin
patching script interpreter paths in /nix/store/znsisldnxhkd1c181436npjidhxdy7a2-xkbd-0.8.18
checking for references to /build in /nix/store/znsisldnxhkd1c181436npjidhxdy7a2-xkbd-0.8.18...
/nix/store/znsisldnxhkd1c181436npjidhxdy7a2-xkbd-0.8.18
```
