From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.2 -> 2.3.3
Date: Thu, 30 Aug 2018 16:26:31 +0000
Message-ID: <45794.c417381065@nixpkgs.nixlore.dev>
In-Reply-To: <45794@nixpkgs.nixlore.dev>
References: <45794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45794#issuecomment-417381065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45794&attempt_id=e19587ff-7c8c-46cc-bcb3-16ff96b649fc)

Attempted: wallabag

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/sensio/distribution-bundle/Resources/bin/build_demo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/sensio/distribution-bundle/Resources/bin/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/paragonie/random_compat/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/doctrine/doctrine-cache-bundle/Tests/travis/install-deps.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/doctrine/migrations/build-phar.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/doctrine/instantiator/.travis.install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/doctrine/orm/docs/bin/generate-docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3/vendor/symfony/symfony/src/Symfony/Component/Intl/Tests/Data/Bundle/Reader/Fixtures/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jyh5a408i590b80lfxiifs6r69j5ra6l-wallabag-2.3.3
```
