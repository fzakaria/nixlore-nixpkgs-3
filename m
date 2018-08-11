From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix tzdata path
Date: Sat, 11 Aug 2018 18:41:58 +0000
Message-ID: <44913.c412294122@nixpkgs.nixlore.dev>
In-Reply-To: <44913@nixpkgs.nixlore.dev>
References: <44913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44913#issuecomment-412294122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44913&attempt_id=47a00d58-c2da-4d59-a501-26b2bf18dee9)

Attempted: postgresql

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sjjhw7kgh4h7k56lp17h9cjy7hyklpkk-postgresql-9.6.9-doc
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sjjhw7kgh4h7k56lp17h9cjy7hyklpkk-postgresql-9.6.9-doc
checking for references to /build in /nix/store/sjjhw7kgh4h7k56lp17h9cjy7hyklpkk-postgresql-9.6.9-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/yjk94r1546acg6gsvzib26vdljrrvdqw-postgresql-9.6.9-man
gzipping man pages under /nix/store/yjk94r1546acg6gsvzib26vdljrrvdqw-postgresql-9.6.9-man/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yjk94r1546acg6gsvzib26vdljrrvdqw-postgresql-9.6.9-man
checking for references to /build in /nix/store/yjk94r1546acg6gsvzib26vdljrrvdqw-postgresql-9.6.9-man...
/nix/store/bz691d0m8q8g72fvf1fyg0s8cr1d20dg-postgresql-9.6.9
```
