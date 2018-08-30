From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.2 -> 2.3.3
Date: Thu, 30 Aug 2018 20:10:58 +0000
Message-ID: <45794.c417451449@nixpkgs.nixlore.dev>
In-Reply-To: <45794@nixpkgs.nixlore.dev>
References: <45794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45794#issuecomment-417451449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45794&attempt_id=cc58c5eb-cae9-47ba-a090-84fff44068fc)

Attempted: wallabag

Partial log (click to expand)
```
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/paragonie/random_compat/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/symfony/symfony/src/Symfony/Component/Intl/Tests/Data/Bundle/Reader/Fixtures/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/doctrine/migrations/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/doctrine/instantiator/.travis.install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/doctrine/orm/docs/bin/generate-docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/doctrine/doctrine-cache-bundle/Tests/travis/install-deps.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/sensio/distribution-bundle/Resources/bin/build_demo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3/vendor/sensio/distribution-bundle/Resources/bin/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3...
/nix/store/sgnqk4n0iyrqpr50lsi7wq17lybjkmmr-wallabag-2.3.3
```
