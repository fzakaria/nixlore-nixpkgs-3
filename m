From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todiff: init at 0.4.0
Date: Sun, 01 Apr 2018 22:31:25 +0000
Message-ID: <38081.c377821882@nixpkgs.nixlore.dev>
In-Reply-To: <38081@nixpkgs.nixlore.dev>
References: <38081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38081#issuecomment-377821882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38081&attempt_id=86834115-0bd2-4255-a6c9-b8cd0f6ffdd4)

Attempted: todiff

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/.fingerprint'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ak1mk1nl5kij57a4gs09ch7ms5d29djl-todiff-0.3.2
shrinking /nix/store/ak1mk1nl5kij57a4gs09ch7ms5d29djl-todiff-0.3.2/bin/todiff
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ak1mk1nl5kij57a4gs09ch7ms5d29djl-todiff-0.3.2/bin
patching script interpreter paths in /nix/store/ak1mk1nl5kij57a4gs09ch7ms5d29djl-todiff-0.3.2
checking for references to /build in /nix/store/ak1mk1nl5kij57a4gs09ch7ms5d29djl-todiff-0.3.2...
/nix/store/ak1mk1nl5kij57a4gs09ch7ms5d29djl-todiff-0.3.2
```
