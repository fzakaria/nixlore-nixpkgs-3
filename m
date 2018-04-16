From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 16 Apr 2018 05:02:43 +0000
Message-ID: <38624.c381480556@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-381480556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=5478b171-8f2a-4e22-a6dd-cd95fc578d52)

Attempted: gdb, lldb, xcbuild

Partial log (click to expand)
```
copying path '/nix/store/34ll1dzs52k1gw8d44ivw3ry9hlb8pk1-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/65vlr4sb6rz125ia3krqhwh29hv8416x-lldb-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j8wyhwi347990b3rcd5mf0iqr1ng6jd1-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/7ld1q91jn1wf37g9r1y2diiqq3gz33n0-clang-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sli8mhk4ybz76dsq27s0ar0jvd0501lf-clang-wrapper-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vyr7ji9pd56k1cn03vdd30nhaqq48132-nixpkgs.xctoolchain' from 'https://cache.nixos.org'...
copying path '/nix/store/9g9mag7w2qmljc73xzrjh7zq2a7qhphg-xcbuild-wrapper-0.1.2-pre' from 'https://cache.nixos.org'...
/nix/store/hw6j3lkcsdlmc9vr00qj0d8771ikjkh6-gdb-8.1
/nix/store/65vlr4sb6rz125ia3krqhwh29hv8416x-lldb-5.0.1
/nix/store/9g9mag7w2qmljc73xzrjh7zq2a7qhphg-xcbuild-wrapper-0.1.2-pre
```
