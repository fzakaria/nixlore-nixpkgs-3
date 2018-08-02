From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trellis: init 2018.08.01
Date: Thu, 02 Aug 2018 08:03:30 +0000
Message-ID: <44328.c409841956@nixpkgs.nixlore.dev>
In-Reply-To: <44328@nixpkgs.nixlore.dev>
References: <44328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44328#issuecomment-409841956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44328&attempt_id=c395340f-a58e-4338-9fc9-76765428da2e)

Attempted: trellis

Partial log (click to expand)
```
-- Installing: /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01/share/trellis/database/COPYING
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01
shrinking /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01/lib/libtrellis.so
shrinking /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01/bin/ecpunpack
shrinking /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01/bin/ecppack
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01/lib  /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01/bin
patching script interpreter paths in /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01
checking for references to /build in /nix/store/hv8cqb4qnqkwigk6mwx4c946j2x0wc98-trellis-2018.08.01...
```
