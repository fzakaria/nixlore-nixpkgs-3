From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.1 -> 2.3.2
Date: Wed, 28 Feb 2018 05:09:12 +0000
Message-ID: <36088.c369123406@nixpkgs.nixlore.dev>
In-Reply-To: <36088@nixpkgs.nixlore.dev>
References: <36088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36088#issuecomment-369123406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36088&attempt_id=0a0653f7-d488-48b6-a6c0-9c9eb5d0dfbb)

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/doctrine/doctrine-cache-bundle/Tests/travis/install-deps.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/doctrine/instantiator/.travis.install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/doctrine/migrations/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/doctrine/orm/docs/bin/generate-docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/paragonie/random_compat/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/sensio/distribution-bundle/Resources/bin/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/sensio/distribution-bundle/Resources/bin/build_demo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2/vendor/symfony/symfony/src/Symfony/Component/Intl/Tests/Data/Bundle/Reader/Fixtures/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ilgakbchs8rqy5kzybyj0hks5czb3syy-wallabag-2.3.2
```
