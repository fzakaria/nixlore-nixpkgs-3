From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: update from 0.1.7 to 0.2.1
Date: Sun, 26 Aug 2018 20:00:33 +0000
Message-ID: <45658.c416066384@nixpkgs.nixlore.dev>
In-Reply-To: <45658@nixpkgs.nixlore.dev>
References: <45658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45658#issuecomment-416066384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45658&attempt_id=c81ee68b-851c-42c9-b366-593d85bfd871)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
make[1]: Leaving directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl6vs23s3vrb94561dv6sps69vialwqj-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/rl6vs23s3vrb94561dv6sps69vialwqj-libyaml-0.2.1
/nix/store/rl6vs23s3vrb94561dv6sps69vialwqj-libyaml-0.2.1
```
