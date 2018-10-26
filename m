From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180922 -> 20181022
Date: Fri, 26 Oct 2018 21:16:15 +0000
Message-ID: <49193.c433545845@nixpkgs.nixlore.dev>
In-Reply-To: <49193@nixpkgs.nixlore.dev>
References: <49193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49193#issuecomment-433545845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49193&attempt_id=22b845f7-39bb-41a5-85d5-f466fe433a22)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022...
/nix/store/fnh6vmygzjmv7ql2ln60h5hax7b8y3na-parallel-20181022
```
