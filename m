From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compton{,-git}: bump to v2, set COMPTON_VERSION so '--version' has sane output
Date: Sat, 15 Sep 2018 10:41:04 +0000
Message-ID: <46685.c421551003@nixpkgs.nixlore.dev>
In-Reply-To: <46685@nixpkgs.nixlore.dev>
References: <46685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46685#issuecomment-421551003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46685&attempt_id=ed1c21f2-6e3a-4a27-b168-5241d84b449d)

Attempted: compton, compton-git

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2
shrinking /nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2/bin/compton
gzipping man pages under /nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2/bin
patching script interpreter paths in /nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2
/nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2/bin/.compton-trans-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2...
/nix/store/5kxzmpb9vjk6m6i5c3qwy00n2bc46c8r-compton-0.1_beta2.5
/nix/store/9r8cp2i5r5j19wxz3w1sc97k2mm1ifqp-compton-git-2
```
