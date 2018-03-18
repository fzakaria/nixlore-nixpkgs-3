From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: fix build
Date: Sun, 18 Mar 2018 08:01:04 +0000
Message-ID: <37147.c373979720@nixpkgs.nixlore.dev>
In-Reply-To: <37147@nixpkgs.nixlore.dev>
References: <37147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37147#issuecomment-373979720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37147&attempt_id=5c532059-51b5-42bc-9be8-689c89926f27)

Attempted: python.pkgs.thumbor, python3.pkgs.thumbor

Partial log (click to expand)
```
shrinking /nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2/lib/python3.6/site-packages/thumbor/ext/filters/_curve.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2/lib  /nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2/bin
patching script interpreter paths in /nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2
checking for references to /build in /nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2...
wrapping `/nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2/bin/thumbor-config'...
wrapping `/nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2/bin/thumbor-url'...
wrapping `/nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2/bin/thumbor'...
/nix/store/hh5vjha804flyxr2yghhc4amq2ja8am6-python2.7-thumbor-6.4.2
/nix/store/bycfxswixw349w650gjny8bgb9vymd0j-python3.6-thumbor-6.4.2
```
