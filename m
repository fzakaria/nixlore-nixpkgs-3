From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.3 -> 3.7.0
Date: Thu, 20 Sep 2018 21:49:32 +0000
Message-ID: <47062.c423345119@nixpkgs.nixlore.dev>
In-Reply-To: <47062@nixpkgs.nixlore.dev>
References: <47062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47062#issuecomment-423345119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47062&attempt_id=b6d3bd95-42f1-40f8-a147-e775c0799188)

Attempted: geos

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-geos-3.7.0.drv-0/geos-3.7.0'
make[2]: Leaving directory '/private/tmp/nix-build-geos-3.7.0.drv-0/geos-3.7.0'
make[1]: Leaving directory '/private/tmp/nix-build-geos-3.7.0.drv-0/geos-3.7.0'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8mi8ligvq0yr90gqv16ds796ia8zkvz-geos-3.7.0/lib  /nix/store/r8mi8ligvq0yr90gqv16ds796ia8zkvz-geos-3.7.0/bin
patching script interpreter paths in /nix/store/r8mi8ligvq0yr90gqv16ds796ia8zkvz-geos-3.7.0
/nix/store/r8mi8ligvq0yr90gqv16ds796ia8zkvz-geos-3.7.0/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
```
