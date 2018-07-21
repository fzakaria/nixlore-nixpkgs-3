From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 17:18:18 +0000
Message-ID: <43900.c406810807@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406810807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=4d7ec973-a7d2-4a05-a386-fe383e118b18)

Attempted: php

Partial log (click to expand)
```
/nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7/bin/peardev: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7...
moving /nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7/sbin/* to /nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/f6pblwjnjp8d3ljzv45b4ib876m03c6a-php-7.2.7-dev
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f6pblwjnjp8d3ljzv45b4ib876m03c6a-php-7.2.7-dev
checking for references to /build in /nix/store/f6pblwjnjp8d3ljzv45b4ib876m03c6a-php-7.2.7-dev...
/nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7
```
