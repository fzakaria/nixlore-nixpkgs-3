From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compton{,-git}: bump to v2, set COMPTON_VERSION so '--version' has sane output
Date: Sat, 15 Sep 2018 10:41:32 +0000
Message-ID: <46685.c421551087@nixpkgs.nixlore.dev>
In-Reply-To: <46685@nixpkgs.nixlore.dev>
References: <46685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46685#issuecomment-421551087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46685&attempt_id=7ee87d43-c5ac-4d37-9c12-48062dca19c6)

Attempted: compton, compton-git

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2
shrinking /nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2/bin/compton
gzipping man pages under /nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2/bin
patching script interpreter paths in /nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2
/nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2/bin/.compton-trans-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2...
/nix/store/j32axrzd2pjip4v2rfxgnzd5qmdz8pjx-compton-0.1_beta2.5
/nix/store/vy2qpw5hw43wiw6a0cf2mb7ik6n53nj6-compton-git-2
```
