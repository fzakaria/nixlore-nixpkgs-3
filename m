From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.3 -> 7.2.4
Date: Wed, 28 Mar 2018 08:03:45 +0000
Message-ID: <37972.c376797883@nixpkgs.nixlore.dev>
In-Reply-To: <37972@nixpkgs.nixlore.dev>
References: <37972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37972#issuecomment-376797883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37972&attempt_id=24c894f7-0057-4beb-a70c-ac1f50541702)

Attempted: php

Partial log (click to expand)
```
/nix/store/zd063j6y1j63yj28jb8fl703r4kywr67-php-7.2.4/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/zd063j6y1j63yj28jb8fl703r4kywr67-php-7.2.4/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/zd063j6y1j63yj28jb8fl703r4kywr67-php-7.2.4/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-php-7.2.4.drv-0 in /nix/store/zd063j6y1j63yj28jb8fl703r4kywr67-php-7.2.4...
moving /nix/store/zd063j6y1j63yj28jb8fl703r4kywr67-php-7.2.4/sbin/* to /nix/store/zd063j6y1j63yj28jb8fl703r4kywr67-php-7.2.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/amvb1gzii17wf1md98f2zdgnsksmw4q2-php-7.2.4-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/amvb1gzii17wf1md98f2zdgnsksmw4q2-php-7.2.4-dev
checking for references to /tmp/nix-build-php-7.2.4.drv-0 in /nix/store/amvb1gzii17wf1md98f2zdgnsksmw4q2-php-7.2.4-dev...
/nix/store/zd063j6y1j63yj28jb8fl703r4kywr67-php-7.2.4
```
