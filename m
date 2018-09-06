From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyproxy: 1.8.4 -> 1.10.0
Date: Thu, 06 Sep 2018 17:31:36 +0000
Message-ID: <46171.c419177698@nixpkgs.nixlore.dev>
In-Reply-To: <46171@nixpkgs.nixlore.dev>
References: <46171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46171#issuecomment-419177698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46171&attempt_id=ee25f28a-a4b0-4cdd-9bda-f13c79d2b5bf)

Attempted: tinyproxy

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k20ndivk53mcwmqhrr2zqas8krqdfvhd-tinyproxy-1.10.0
shrinking /nix/store/k20ndivk53mcwmqhrr2zqas8krqdfvhd-tinyproxy-1.10.0/bin/tinyproxy
gzipping man pages under /nix/store/k20ndivk53mcwmqhrr2zqas8krqdfvhd-tinyproxy-1.10.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k20ndivk53mcwmqhrr2zqas8krqdfvhd-tinyproxy-1.10.0/bin
patching script interpreter paths in /nix/store/k20ndivk53mcwmqhrr2zqas8krqdfvhd-tinyproxy-1.10.0
checking for references to /build in /nix/store/k20ndivk53mcwmqhrr2zqas8krqdfvhd-tinyproxy-1.10.0...
/nix/store/k20ndivk53mcwmqhrr2zqas8krqdfvhd-tinyproxy-1.10.0
```
