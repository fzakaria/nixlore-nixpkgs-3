From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch_extras: 0.2 -> 0.3
Date: Mon, 07 May 2018 03:06:06 +0000
Message-ID: <40057.c386945147@nixpkgs.nixlore.dev>
In-Reply-To: <40057@nixpkgs.nixlore.dev>
References: <40057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40057#issuecomment-386945147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40057&attempt_id=aafd617d-9c0b-448e-8340-fef77b35279f)

Attempted: tsearch_extras

Partial log (click to expand)
```
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -O2 -fPIC -L/nix/store/yahvilyfqpraglhkifvnf63ryhpm0i32-postgresql-9.6.8-lib/lib -L/nix/store/d6gmwphhzh4gcbsfciaz8mld01q17zpn-libxml2-2.9.7/lib  -Wl,--as-needed -Wl,-rpath,'/nix/store/yahvilyfqpraglhkifvnf63ryhpm0i32-postgresql-9.6.8-lib/lib',--enable-new-dtags  -shared -o tsearch_extras.so tsearch_extras.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k5vsizbqbcbvq9w6fywvq8x40j181hpw-tsearch-extras-0.3
shrinking /nix/store/k5vsizbqbcbvq9w6fywvq8x40j181hpw-tsearch-extras-0.3/lib/tsearch_extras.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5vsizbqbcbvq9w6fywvq8x40j181hpw-tsearch-extras-0.3/lib  /nix/store/k5vsizbqbcbvq9w6fywvq8x40j181hpw-tsearch-extras-0.3/bin
patching script interpreter paths in /nix/store/k5vsizbqbcbvq9w6fywvq8x40j181hpw-tsearch-extras-0.3
checking for references to /build in /nix/store/k5vsizbqbcbvq9w6fywvq8x40j181hpw-tsearch-extras-0.3...
/nix/store/k5vsizbqbcbvq9w6fywvq8x40j181hpw-tsearch-extras-0.3
```
