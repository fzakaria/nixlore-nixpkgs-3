From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.22 -> 9.24 (security)
Date: Tue, 04 Sep 2018 16:35:55 +0000
Message-ID: <46047.c418435259@nixpkgs.nixlore.dev>
In-Reply-To: <46047@nixpkgs.nixlore.dev>
References: <46047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46047#issuecomment-418435259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46047&attempt_id=4076e4c3-8f5d-471e-a793-acd1fd29bdb6)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rdwxxvyllxsddb28xyralkq9j89dig1v-ghostscript-9.24-man
gzipping man pages under /nix/store/rdwxxvyllxsddb28xyralkq9j89dig1v-ghostscript-9.24-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rdwxxvyllxsddb28xyralkq9j89dig1v-ghostscript-9.24-man
checking for references to /build in /nix/store/rdwxxvyllxsddb28xyralkq9j89dig1v-ghostscript-9.24-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/jr9gfhcnq2cjslr18b92mn0x8ryzk6mr-ghostscript-9.24-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jr9gfhcnq2cjslr18b92mn0x8ryzk6mr-ghostscript-9.24-doc
checking for references to /build in /nix/store/jr9gfhcnq2cjslr18b92mn0x8ryzk6mr-ghostscript-9.24-doc...
/nix/store/mf7hqdyv7vx27rzb9q60p8gbbiid647g-ghostscript-9.24
```
