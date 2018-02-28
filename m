From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinxsearch: 2.2.8 -> 2.2.11
Date: Wed, 28 Feb 2018 04:18:58 +0000
Message-ID: <36030.c369116667@nixpkgs.nixlore.dev>
In-Reply-To: <36030@nixpkgs.nixlore.dev>
References: <36030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36030#issuecomment-369116667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36030&attempt_id=32d74295-7f27-447e-b8b2-58afc33d5202)

Partial log (click to expand)
```
mkdir -p /nix/store/8fsl8ymx56ifih3p08na1wicill7kfha-sphinxsearch-2.2.11/var/data && mkdir -p /nix/store/8fsl8ymx56ifih3p08na1wicill7kfha-sphinxsearch-2.2.11/var/log
make[3]: Leaving directory '/private/tmp/nix-build-sphinxsearch-2.2.11.drv-0/sphinx-2.2.11-release'
make[2]: Leaving directory '/private/tmp/nix-build-sphinxsearch-2.2.11.drv-0/sphinx-2.2.11-release'
make[1]: Leaving directory '/private/tmp/nix-build-sphinxsearch-2.2.11.drv-0/sphinx-2.2.11-release'
post-installation fixup
gzipping man pages under /nix/store/8fsl8ymx56ifih3p08na1wicill7kfha-sphinxsearch-2.2.11/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8fsl8ymx56ifih3p08na1wicill7kfha-sphinxsearch-2.2.11/bin
patching script interpreter paths in /nix/store/8fsl8ymx56ifih3p08na1wicill7kfha-sphinxsearch-2.2.11
/nix/store/8fsl8ymx56ifih3p08na1wicill7kfha-sphinxsearch-2.2.11
```
