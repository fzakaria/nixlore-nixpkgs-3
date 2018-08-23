From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astrolabe-generator: init at 3.3
Date: Thu, 23 Aug 2018 20:34:31 +0000
Message-ID: <45429.c415562169@nixpkgs.nixlore.dev>
In-Reply-To: <45429@nixpkgs.nixlore.dev>
References: <45429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45429#issuecomment-415562169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45429&attempt_id=904a0825-f74e-47be-85fd-0fe7bfb28497)

Attempted: astrolabe-generator

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8pv5anzv3p8rc29g2zssml6jxpika0s4-astrolabe-generator-3.3
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/8pv5anzv3p8rc29g2zssml6jxpika0s4-astrolabe-generator-3.3/bin
patching script interpreter paths in /nix/store/8pv5anzv3p8rc29g2zssml6jxpika0s4-astrolabe-generator-3.3
checking for references to /build in /nix/store/8pv5anzv3p8rc29g2zssml6jxpika0s4-astrolabe-generator-3.3...
/nix/store/8pv5anzv3p8rc29g2zssml6jxpika0s4-astrolabe-generator-3.3
```
