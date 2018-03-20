From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: patch for nix 2.0
Date: Tue, 20 Mar 2018 16:33:50 +0000
Message-ID: <37459.c374665935@nixpkgs.nixlore.dev>
In-Reply-To: <37459@nixpkgs.nixlore.dev>
References: <37459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37459#issuecomment-374665935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37459&attempt_id=6acf1ad8-6e2d-4200-9e01-3165395b5a6c)

Attempted: nix-serve

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3wlr24vgwmxp0nbazyvkydc09razkivn-nix-serve-0.2-e4675e3
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wlr24vgwmxp0nbazyvkydc09razkivn-nix-serve-0.2-e4675e3/libexec  /nix/store/3wlr24vgwmxp0nbazyvkydc09razkivn-nix-serve-0.2-e4675e3/bin
patching script interpreter paths in /nix/store/3wlr24vgwmxp0nbazyvkydc09razkivn-nix-serve-0.2-e4675e3
checking for references to /tmp/nix-build-nix-serve-0.2-e4675e3.drv-0 in /nix/store/3wlr24vgwmxp0nbazyvkydc09razkivn-nix-serve-0.2-e4675e3...
```
