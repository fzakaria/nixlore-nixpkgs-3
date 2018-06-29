From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: unstable 2018.02.02 -> stable v1.0.1
Date: Fri, 29 Jun 2018 22:54:07 +0000
Message-ID: <42756.c401493275@nixpkgs.nixlore.dev>
In-Reply-To: <42756@nixpkgs.nixlore.dev>
References: <42756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42756#issuecomment-401493275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42756&attempt_id=bf22c653-6eed-4d26-b368-1b74868b5ebe)

Attempted: lego

Partial log (click to expand)
```
shrinking /nix/store/0w3aqzgmhm14sg51myxg7ywwzbyfq6qk-lego-1.0.1-bin/bin/lego
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w3aqzgmhm14sg51myxg7ywwzbyfq6qk-lego-1.0.1-bin/bin
patching script interpreter paths in /nix/store/0w3aqzgmhm14sg51myxg7ywwzbyfq6qk-lego-1.0.1-bin
checking for references to /build in /nix/store/0w3aqzgmhm14sg51myxg7ywwzbyfq6qk-lego-1.0.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/sm7sd85s6sy73k32mkk9vwx6zx84205p-lego-1.0.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sm7sd85s6sy73k32mkk9vwx6zx84205p-lego-1.0.1
checking for references to /build in /nix/store/sm7sd85s6sy73k32mkk9vwx6zx84205p-lego-1.0.1...
/nix/store/0w3aqzgmhm14sg51myxg7ywwzbyfq6qk-lego-1.0.1-bin
```
