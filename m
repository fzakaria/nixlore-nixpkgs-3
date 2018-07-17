From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.12.2
Date: Tue, 17 Jul 2018 02:36:11 +0000
Message-ID: <43648.c405440681@nixpkgs.nixlore.dev>
In-Reply-To: <43648@nixpkgs.nixlore.dev>
References: <43648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43648#issuecomment-405440681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43648&attempt_id=1e7964f6-c39a-4661-9dc7-752e72cefccd)

Attempted: bind, dnsutils

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/7v65by0n9607fch471wxn5kbwawkk7l4-bind-9.12.2-dnsutils
checking for references to /build in /nix/store/7v65by0n9607fch471wxn5kbwawkk7l4-bind-9.12.2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/ymhwmm396b7k7ah449qxl1kgrkxyh7if-bind-9.12.2-host
shrinking /nix/store/ymhwmm396b7k7ah449qxl1kgrkxyh7if-bind-9.12.2-host/bin/host
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymhwmm396b7k7ah449qxl1kgrkxyh7if-bind-9.12.2-host/bin
patching script interpreter paths in /nix/store/ymhwmm396b7k7ah449qxl1kgrkxyh7if-bind-9.12.2-host
checking for references to /build in /nix/store/ymhwmm396b7k7ah449qxl1kgrkxyh7if-bind-9.12.2-host...
/nix/store/6784vf44s3kc4mwfwz7nsgs1jr2si278-bind-9.12.2
/nix/store/7v65by0n9607fch471wxn5kbwawkk7l4-bind-9.12.2-dnsutils
```
