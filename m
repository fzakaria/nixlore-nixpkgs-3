From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-{4,5,6}: patch compiler-rt to enable basic sanitizer and xray support on musl
Date: Thu, 15 Mar 2018 01:32:07 +0000
Message-ID: <37049.c373230477@nixpkgs.nixlore.dev>
In-Reply-To: <37049@nixpkgs.nixlore.dev>
References: <37049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37049#issuecomment-373230477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37049&attempt_id=05004095-08d7-41c7-9c5e-9ee1f9d7702a)

Attempted: llvm_5

Partial log (click to expand)
```
these paths will be fetched (28.35 MiB download, 160.76 MiB unpacked):
  /nix/store/c9kf33wjsg73gpzi3ryb0fqa404xmdms-llvm-5.0.1
  /nix/store/k8dckp4gvgddwyzm45lrvwbrwf5rb1b3-llvm-5.0.1-lib
  /nix/store/qrmafbra795hcp0kvkfvzj3v50p4071r-libc++abi-5.0.1
copying path '/nix/store/qrmafbra795hcp0kvkfvzj3v50p4071r-libc++abi-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k8dckp4gvgddwyzm45lrvwbrwf5rb1b3-llvm-5.0.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c9kf33wjsg73gpzi3ryb0fqa404xmdms-llvm-5.0.1' from 'https://cache.nixos.org'...
/nix/store/c9kf33wjsg73gpzi3ryb0fqa404xmdms-llvm-5.0.1
```
