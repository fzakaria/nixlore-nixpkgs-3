From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbd: init at 0.8.18
Date: Sat, 25 Aug 2018 18:24:09 +0000
Message-ID: <45623.c415987722@nixpkgs.nixlore.dev>
In-Reply-To: <45623@nixpkgs.nixlore.dev>
References: <45623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45623#issuecomment-415987722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45623&attempt_id=a3b21575-f8cc-4bff-b6de-07c0cf220001)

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
