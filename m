From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-piv-tool: 1.6.1 -> 1.6.2
Date: Thu, 20 Sep 2018 05:26:23 +0000
Message-ID: <46929.c423044338@nixpkgs.nixlore.dev>
In-Reply-To: <46929@nixpkgs.nixlore.dev>
References: <46929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46929#issuecomment-423044338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46929&attempt_id=c31f8228-2125-4046-810e-aac87180a1f8)

Attempted: yubico-piv-tool

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2
shrinking /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2/bin/yubico-piv-tool
shrinking /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2/lib/libykcs11.so.1.4.4
shrinking /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2/lib/libykpiv.so.1.4.4
gzipping man pages under /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2/lib  /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2/bin
patching script interpreter paths in /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2
checking for references to /build in /nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2...
/nix/store/vzv4adlvxlgzf241zyjxg31kpw6mrvrm-yubico-piv-tool-1.6.2
```
