From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 16:54:33 +0000
Message-ID: <43900.c406809464@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406809464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=059a450c-5a83-4634-b939-7ef9d7e0b765)

Attempted: php56, php70, php71, php72

Partial log (click to expand)
```
checking for references to /build in /nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7...
moving /nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7/sbin/* to /nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/f6pblwjnjp8d3ljzv45b4ib876m03c6a-php-7.2.7-dev
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f6pblwjnjp8d3ljzv45b4ib876m03c6a-php-7.2.7-dev
checking for references to /build in /nix/store/f6pblwjnjp8d3ljzv45b4ib876m03c6a-php-7.2.7-dev...
/nix/store/mj957dr89n77m8q0myakm24z75w0n4s5-php-5.6.36
/nix/store/n93xfsgbgli26vdkms9pv5y4wm099x00-php-7.0.30
/nix/store/x2ddi6pyl1wnskpka5y9m57m5j10lz86-php-7.1.19
/nix/store/y75zb19hzapwn42vwga4f9x37mrkv65y-php-7.2.7
```
