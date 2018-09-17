From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: fix tests
Date: Mon, 17 Sep 2018 01:12:40 +0000
Message-ID: <46762.c421865654@nixpkgs.nixlore.dev>
In-Reply-To: <46762@nixpkgs.nixlore.dev>
References: <46762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46762#issuecomment-421865654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46762&attempt_id=664880c5-5e9f-493c-a497-cd29ddbf68d5)

Attempted: ostree

Partial log (click to expand)
```
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-pull-override-url.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-gpg-signed-commit.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-refs-collections.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-help.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-pull-mirrorlist.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-pull-commit-only.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-fsck-collections.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-admin-pull-deploy-commit.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ygfda0pw53nnd3ldww0vf8p5g2akaffb-ostree-2018.8-installedTests...
/nix/store/z4fg5xbz59s0mfhdq5ixas3x0hs0czsj-ostree-2018.8
```
