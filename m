From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: ship with development headers
Date: Sun, 25 Feb 2018 18:56:24 +0000
Message-ID: <35568.c368334517@nixpkgs.nixlore.dev>
In-Reply-To: <35568@nixpkgs.nixlore.dev>
References: <35568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35568#issuecomment-368334517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35568&attempt_id=0dc93254-1f60-49c8-ac62-5d21f756f2fb)

Partial log (click to expand)
```
gzipping man pages under /nix/store/337mwnh184war0hf7gpn7k90k7qjxc2p-nodejs-6.13.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/337mwnh184war0hf7gpn7k90k7qjxc2p-nodejs-6.13.0/lib  /nix/store/337mwnh184war0hf7gpn7k90k7qjxc2p-nodejs-6.13.0/bin 
patching script interpreter paths in /nix/store/337mwnh184war0hf7gpn7k90k7qjxc2p-nodejs-6.13.0
checking for references to /tmp/nix-build-nodejs-6.13.0.drv-0 in /nix/store/337mwnh184war0hf7gpn7k90k7qjxc2p-nodejs-6.13.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/132qa5in1lp3kq8q43hq8m31mclcwbkq-nodejs-6.13.0-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/132qa5in1lp3kq8q43hq8m31mclcwbkq-nodejs-6.13.0-dev/bin 
patching script interpreter paths in /nix/store/132qa5in1lp3kq8q43hq8m31mclcwbkq-nodejs-6.13.0-dev
checking for references to /tmp/nix-build-nodejs-6.13.0.drv-0 in /nix/store/132qa5in1lp3kq8q43hq8m31mclcwbkq-nodejs-6.13.0-dev...
```
