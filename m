From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq_server: Don't use getconf optimization on non-Linux systems
Date: Fri, 18 May 2018 19:57:07 +0000
Message-ID: <40738.c390315713@nixpkgs.nixlore.dev>
In-Reply-To: <40738@nixpkgs.nixlore.dev>
References: <40738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40738#issuecomment-390315713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40738&attempt_id=d90cbadb-ac41-4f1b-94e5-f02258fc0ad7)

Attempted: rabbitmq_server

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/37pd4zyw88x1cwipywgh4cmyqnzy7r65-rabbitmq-server-3.6.15-man
gzipping man pages under /nix/store/37pd4zyw88x1cwipywgh4cmyqnzy7r65-rabbitmq-server-3.6.15-man/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/37pd4zyw88x1cwipywgh4cmyqnzy7r65-rabbitmq-server-3.6.15-man
checking for references to /build in /nix/store/37pd4zyw88x1cwipywgh4cmyqnzy7r65-rabbitmq-server-3.6.15-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/y5hyclpb2n2ycxwnph4h344pvyc460l8-rabbitmq-server-3.6.15-doc
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y5hyclpb2n2ycxwnph4h344pvyc460l8-rabbitmq-server-3.6.15-doc
checking for references to /build in /nix/store/y5hyclpb2n2ycxwnph4h344pvyc460l8-rabbitmq-server-3.6.15-doc...
/nix/store/b1h40hwxj49d9ljz928bqvhyf5pnsq4y-rabbitmq-server-3.6.15
```
