From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.7.8 -> 3.7.9
Date: Sun, 18 Nov 2018 10:53:43 +0000
Message-ID: <50573.c439683674@nixpkgs.nixlore.dev>
In-Reply-To: <50573@nixpkgs.nixlore.dev>
References: <50573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50573#issuecomment-439683674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50573&attempt_id=2bde23cd-f929-4132-8185-87e36f73dbb8)

Attempted: rabbitmq-server

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pakazpf5zv2ga8sa0dpl93prc57ffqfy-rabbitmq-server-3.7.9-man
gzipping man pages under /nix/store/pakazpf5zv2ga8sa0dpl93prc57ffqfy-rabbitmq-server-3.7.9-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pakazpf5zv2ga8sa0dpl93prc57ffqfy-rabbitmq-server-3.7.9-man
checking for references to /build in /nix/store/pakazpf5zv2ga8sa0dpl93prc57ffqfy-rabbitmq-server-3.7.9-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/pslyx82lny4bvz4aim4wm6zmnp51v84x-rabbitmq-server-3.7.9-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pslyx82lny4bvz4aim4wm6zmnp51v84x-rabbitmq-server-3.7.9-doc
checking for references to /build in /nix/store/pslyx82lny4bvz4aim4wm6zmnp51v84x-rabbitmq-server-3.7.9-doc...
/nix/store/c1axh1285kb5ccrp5ya6rwwxfchl7c8s-rabbitmq-server-3.7.9
```
