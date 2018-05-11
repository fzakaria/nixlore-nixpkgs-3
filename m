From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cava: 0.6.0 -> 0.6.1
Date: Fri, 11 May 2018 16:54:10 +0000
Message-ID: <40372.c388421839@nixpkgs.nixlore.dev>
In-Reply-To: <40372@nixpkgs.nixlore.dev>
References: <40372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40372#issuecomment-388421839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40372&attempt_id=a450b0df-0819-4520-b4d8-3eddfed3c32e)

Attempted: cava

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1
shrinking /nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1/bin/cava
shrinking /nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1/lib/libiniparser.so.4.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1/lib  /nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1/bin
patching script interpreter paths in /nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1
checking for references to /build in /nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1...
/nix/store/j7r4iing82n872vjrd2dys4b4jzkga9f-cava-0.6.1
```
