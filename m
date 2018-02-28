From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.10.0 -> 0.11.0
Date: Wed, 28 Feb 2018 04:43:43 +0000
Message-ID: <36056.c369120007@nixpkgs.nixlore.dev>
In-Reply-To: <36056@nixpkgs.nixlore.dev>
References: <36056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36056#issuecomment-369120007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36056&attempt_id=e0fafecc-9559-45f0-8f82-7764df782665)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-thrift-0.11.0.drv-0/thrift-0.11.0'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-thrift-0.11.0.drv-0/thrift-0.11.0'
make[1]: Leaving directory '/private/tmp/nix-build-thrift-0.11.0.drv-0/thrift-0.11.0'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9hn89zvfcjw3429y05mm6iqmnwy9m6bp-thrift-0.11.0/lib  /nix/store/9hn89zvfcjw3429y05mm6iqmnwy9m6bp-thrift-0.11.0/bin
patching script interpreter paths in /nix/store/9hn89zvfcjw3429y05mm6iqmnwy9m6bp-thrift-0.11.0
/nix/store/9hn89zvfcjw3429y05mm6iqmnwy9m6bp-thrift-0.11.0
```
