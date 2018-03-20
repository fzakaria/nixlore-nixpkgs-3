From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.1.0 -> 6.1.1
Date: Tue, 20 Mar 2018 19:31:34 +0000
Message-ID: <37481.c374727800@nixpkgs.nixlore.dev>
In-Reply-To: <37481@nixpkgs.nixlore.dev>
References: <37481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37481#issuecomment-374727800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37481&attempt_id=40bbaf6f-da0e-41fe-955a-89b2d02a4844)

Attempted: libpqxx

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-libpqxx-6.1.1.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-libpqxx-6.1.1.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kk2j3iz4kllp58v3k0jy88pr78gqb53d-libpqxx-6.1.1
shrinking /nix/store/kk2j3iz4kllp58v3k0jy88pr78gqb53d-libpqxx-6.1.1/lib/libpqxx-6.1.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kk2j3iz4kllp58v3k0jy88pr78gqb53d-libpqxx-6.1.1/lib  /nix/store/kk2j3iz4kllp58v3k0jy88pr78gqb53d-libpqxx-6.1.1/bin
patching script interpreter paths in /nix/store/kk2j3iz4kllp58v3k0jy88pr78gqb53d-libpqxx-6.1.1
/nix/store/kk2j3iz4kllp58v3k0jy88pr78gqb53d-libpqxx-6.1.1/bin/pqxx-config: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-libpqxx-6.1.1.drv-0 in /nix/store/kk2j3iz4kllp58v3k0jy88pr78gqb53d-libpqxx-6.1.1...
```
