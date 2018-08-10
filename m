From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Fri, 10 Aug 2018 23:13:24 +0000
Message-ID: <44840.c412229326@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-412229326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=f9b5a186-a02c-4a61-bd37-a2440dc10995)

Attempted: mruby

Partial log (click to expand)
```
   OK: 16
   KO: 0
Crash: 0
 Time: 0.33 seconds
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/891w8wp4cnkg7kl5zxsf6a0yhwijf9df-mruby-1.4.1/lib  /nix/store/891w8wp4cnkg7kl5zxsf6a0yhwijf9df-mruby-1.4.1/bin
patching script interpreter paths in /nix/store/891w8wp4cnkg7kl5zxsf6a0yhwijf9df-mruby-1.4.1
/nix/store/891w8wp4cnkg7kl5zxsf6a0yhwijf9df-mruby-1.4.1
```
