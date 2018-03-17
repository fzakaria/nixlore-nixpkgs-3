From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nq: 0.2.2 -> 0.3.1
Date: Sat, 17 Mar 2018 09:03:27 +0000
Message-ID: <37234.c373905503@nixpkgs.nixlore.dev>
In-Reply-To: <37234@nixpkgs.nixlore.dev>
References: <37234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37234#issuecomment-373905503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37234&attempt_id=867e70b4-f329-43a0-98a6-77b995dd19ed)

Attempted: nq

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1
shrinking /nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1/bin/fq
shrinking /nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1/bin/nq
gzipping man pages under /nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1/bin
patching script interpreter paths in /nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1
/nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1/bin/tq: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1...
/nix/store/7xd7bg1mfl3mmz7v1srxvwd22k8g9lmc-nq-0.3.1
```
