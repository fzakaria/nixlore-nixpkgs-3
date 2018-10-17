From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.16.3 -> 1.16.6
Date: Wed, 17 Oct 2018 15:40:18 +0000
Message-ID: <48629.c430679773@nixpkgs.nixlore.dev>
In-Reply-To: <48629@nixpkgs.nixlore.dev>
References: <48629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48629#issuecomment-430679773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48629&attempt_id=d9a93a4a-1b59-453b-b335-490dde79139a)

Attempted: bundler

Partial log (click to expand)
```
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/0058clgzm5zigl6jax0xlf6mq8pp97rk-bundler-1.16.4/lib/ruby/gems/2.5.0/bin
  Gem home: /nix/store/0058clgzm5zigl6jax0xlf6mq8pp97rk-bundler-1.16.4/lib/ruby/gems/2.5.0
Successfully installed bundler-1.16.4
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0058clgzm5zigl6jax0xlf6mq8pp97rk-bundler-1.16.4
checking for references to /build in /nix/store/0058clgzm5zigl6jax0xlf6mq8pp97rk-bundler-1.16.4...
/nix/store/0058clgzm5zigl6jax0xlf6mq8pp97rk-bundler-1.16.4
```
