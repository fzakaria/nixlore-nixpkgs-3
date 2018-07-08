From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Sun, 08 Jul 2018 21:11:21 +0000
Message-ID: <43227.c403317509@nixpkgs.nixlore.dev>
In-Reply-To: <43227@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227#issuecomment-403317509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43227&attempt_id=91b143d6-c275-47e5-9165-dd1f2b265f27)

Attempted: dnscrypt-proxy2

Partial log (click to expand)
```
/private/tmp/nix-build-dnscrypt-proxy2-2.0.15.drv-0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/26zc6gnzhmisz7bp0qj0zmkrpg06pg9n-dnscrypt-proxy2-2.0.15-bin/bin
patching script interpreter paths in /nix/store/26zc6gnzhmisz7bp0qj0zmkrpg06pg9n-dnscrypt-proxy2-2.0.15-bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/905gbckr6kwyzg7wkb02s3bx3x72vdks-dnscrypt-proxy2-2.0.15
/nix/store/905gbckr6kwyzg7wkb02s3bx3x72vdks-dnscrypt-proxy2-2.0.15/share/go/src/github.com/jedisct1/dnscrypt-proxy/vendor/github.com/coreos/go-systemd/test: interpreter directive changed from "/bin/bash -e" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash -e"
/nix/store/905gbckr6kwyzg7wkb02s3bx3x72vdks-dnscrypt-proxy2-2.0.15/share/go/src/github.com/jedisct1/dnscrypt-proxy/vendor/github.com/kardianos/service/linux-test-su.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/26zc6gnzhmisz7bp0qj0zmkrpg06pg9n-dnscrypt-proxy2-2.0.15-bin
```
