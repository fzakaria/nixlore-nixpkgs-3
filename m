From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-c: 0.8.0 -> 0.9.0
Date: Fri, 11 May 2018 07:39:27 +0000
Message-ID: <40323.c388286725@nixpkgs.nixlore.dev>
In-Reply-To: <40323@nixpkgs.nixlore.dev>
References: <40323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40323#issuecomment-388286725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40323&attempt_id=fb76a46b-a5e1-46fc-abd8-a2f2a68a966b)

Attempted: rabbitmq-c

Partial log (click to expand)
```
-- Installing: /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0/bin/amqp-publish
-- Installing: /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0/bin/amqp-get
-- Installing: /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0/bin/amqp-consume
-- Installing: /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0/bin/amqp-declare-queue
-- Installing: /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0/bin/amqp-delete-queue
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0/lib  /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0/bin
patching script interpreter paths in /nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0
/nix/store/a4hg2xv9cb4ahfsd27jd13s0v7g7482m-rabbitmq-c-0.9.0
```
