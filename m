From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.1 -> 2.3.2
Date: Wed, 28 Feb 2018 05:17:34 +0000
Message-ID: <36088.c369124566@nixpkgs.nixlore.dev>
In-Reply-To: <36088@nixpkgs.nixlore.dev>
References: <36088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36088#issuecomment-369124566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36088&attempt_id=489135a1-117a-477c-8000-7fe161e3b462)

Partial log (click to expand)
```
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/doctrine/orm/docs/bin/generate-docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/doctrine/doctrine-cache-bundle/Tests/travis/install-deps.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/doctrine/migrations/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/doctrine/instantiator/.travis.install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/paragonie/random_compat/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/sensio/distribution-bundle/Resources/bin/build_demo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/sensio/distribution-bundle/Resources/bin/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2/vendor/symfony/symfony/src/Symfony/Component/Intl/Tests/Data/Bundle/Reader/Fixtures/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-wallabag-2.3.2.drv-0 in /nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2...
/nix/store/m39kk8d2vibl17jm2zsbvscx9giyinjv-wallabag-2.3.2
```
