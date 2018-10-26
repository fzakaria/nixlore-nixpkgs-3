From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Fri, 26 Oct 2018 17:15:42 +0000
Message-ID: <32175.c433480090@nixpkgs.nixlore.dev>
In-Reply-To: <32175@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#issuecomment-433480090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32175&attempt_id=0a06c9b8-2d83-4d3f-9f06-d5e914f3417a)

Attempted: apt-dater

Partial log (click to expand)
```
gzipping man pages under /nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/lib  /nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/bin
patching script interpreter paths in /nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3
/nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/lib/apt-dater/pcre-less: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/lib/apt-dater/tmux-hint: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/lib/apt-dater/ssh-addonce: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/lib/apt-dater/cmd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3/bin/adsh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/glc2wbyadjvbm4h32ww4kpj0n4w5gjxb-apt-dater-1.0.3...
```
