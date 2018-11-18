From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.7.8 -> 3.7.9
Date: Sun, 18 Nov 2018 10:54:10 +0000
Message-ID: <50573.c439683701@nixpkgs.nixlore.dev>
In-Reply-To: <50573@nixpkgs.nixlore.dev>
References: <50573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50573#issuecomment-439683701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50573&attempt_id=0216a8f0-e377-46bc-bd8e-c440e4dce2e8)

Attempted: rabbitmq-server

Partial log (click to expand)
```
/nix/store/vlzbf84afab9xma4j17dwlc7nhx884jw-rabbitmq-server-3.7.9/sbin/rabbitmq-plugins: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vlzbf84afab9xma4j17dwlc7nhx884jw-rabbitmq-server-3.7.9/sbin/rabbitmq-server: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vlzbf84afab9xma4j17dwlc7nhx884jw-rabbitmq-server-3.7.9/sbin/rabbitmqctl: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
moving /nix/store/vlzbf84afab9xma4j17dwlc7nhx884jw-rabbitmq-server-3.7.9/sbin/* to /nix/store/vlzbf84afab9xma4j17dwlc7nhx884jw-rabbitmq-server-3.7.9/bin
gzipping man pages under /nix/store/3ikvfx6fm5kdy2k0fm08f5h42hg00ygr-rabbitmq-server-3.7.9-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3ikvfx6fm5kdy2k0fm08f5h42hg00ygr-rabbitmq-server-3.7.9-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qz7b0myij1i761dy8vv202mywk7gg7m3-rabbitmq-server-3.7.9-doc
/nix/store/vlzbf84afab9xma4j17dwlc7nhx884jw-rabbitmq-server-3.7.9
```
