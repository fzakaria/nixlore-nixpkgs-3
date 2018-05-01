From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 04:20:01 +0000
Message-ID: <39790.c385595682@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385595682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=b72621be-e5e2-4a0b-a8db-d0a747617a9a)

Attempted: dejagnu, dirmngr, inetutils, moe

Partial log (click to expand)
```
shrinking /nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4/bin/hostname
gzipping man pages under /nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4/libexec  /nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4/bin
patching script interpreter paths in /nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4
checking for references to /build in /nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4...
/nix/store/9yw8hjbvj7gbyc78ryvq0yjfrnwr2kh0-dejagnu-1.6
/nix/store/jrzr19ffqny4qfcy7rlynhyx3l9h718w-dirmngr-1.1.1
/nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4
/nix/store/bqjzgirz1szynqk4fhkqcaz20ksys3mj-moe-1.9
```
