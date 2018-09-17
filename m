From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: fix tests
Date: Mon, 17 Sep 2018 01:14:45 +0000
Message-ID: <46762.c421865966@nixpkgs.nixlore.dev>
In-Reply-To: <46762@nixpkgs.nixlore.dev>
References: <46762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46762#issuecomment-421865966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46762&attempt_id=591d19d2-8af2-4f54-8990-6f7c36da2cdb)

Attempted: ostree

Partial log (click to expand)
```
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-remote-headers.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-remote-add.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-archivez.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-pull-subpath.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic-root.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic-user-only.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic-user.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/j306cn1vb60lamfssynigw25hgi3x9wc-ostree-2018.8-installedTests...
/nix/store/qkfvv1h0y585nazkrr3glk5qgl8wyyrd-ostree-2018.8
```
