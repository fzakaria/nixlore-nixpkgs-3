From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: 3.4.8 -> 3.5.0
Date: Thu, 15 Mar 2018 13:37:14 +0000
Message-ID: <37106.c373377933@nixpkgs.nixlore.dev>
In-Reply-To: <37106@nixpkgs.nixlore.dev>
References: <37106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37106#issuecomment-373377933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37106&attempt_id=88de4a4b-70a9-4759-8424-3e92d8624ede)

Attempted: sassc

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/tmp/nix-build-sassc-3.5.0.drv-0/sassc-3.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jw8q07zqpmpzny6qz3zx2slxjng7lf9i-sassc-3.5.0
shrinking /nix/store/jw8q07zqpmpzny6qz3zx2slxjng7lf9i-sassc-3.5.0/bin/sassc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jw8q07zqpmpzny6qz3zx2slxjng7lf9i-sassc-3.5.0/bin 
patching script interpreter paths in /nix/store/jw8q07zqpmpzny6qz3zx2slxjng7lf9i-sassc-3.5.0
checking for references to /tmp/nix-build-sassc-3.5.0.drv-0 in /nix/store/jw8q07zqpmpzny6qz3zx2slxjng7lf9i-sassc-3.5.0...
/nix/store/jw8q07zqpmpzny6qz3zx2slxjng7lf9i-sassc-3.5.0
```
