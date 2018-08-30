From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.2 -> 2.3.3
Date: Thu, 30 Aug 2018 16:27:01 +0000
Message-ID: <45794.c417381245@nixpkgs.nixlore.dev>
In-Reply-To: <45794@nixpkgs.nixlore.dev>
References: <45794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45794#issuecomment-417381245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45794&attempt_id=b132654b-1564-4821-8507-a12c27dcd92e)

Attempted: wallabag

Partial log (click to expand)
```
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3/vendor/sensio/distribution-bundle/Resources/bin/build_demo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3/vendor/sensio/distribution-bundle/Resources/bin/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3/vendor/paragonie/random_compat/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3/vendor/doctrine/orm/docs/bin/generate-docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3/vendor/doctrine/migrations/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3/vendor/doctrine/instantiator/.travis.install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3/vendor/doctrine/doctrine-cache-bundle/Tests/travis/install-deps.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3...
/nix/store/dvc4kjwvjmshx5d1j2hn820b4yzy5q1h-wallabag-2.3.3
```
