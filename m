From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.apcu: {4.0.7,5.1.8} -> {4.0.7,5.1.11}
Date: Sun, 24 Jun 2018 20:33:57 +0000
Message-ID: <42385.c399785582@nixpkgs.nixlore.dev>
In-Reply-To: <42385@nixpkgs.nixlore.dev>
References: <42385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42385#issuecomment-399785582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42385&attempt_id=66ae7d44-990a-4244-ac70-d806f96b5daf)

Attempted: phpPackages.apcu, phpPackages.apcu51, php56Packages.apcu40

Partial log (click to expand)
```
mkdir: cannot create directory '/nix/store/af0x9c3inyz2h8n3ich5kvv10cv7gdhp-php-7.2.7-dev/include/php/ext/apcu': Permission denied
mkdir: cannot create directory '/nix/store/af0x9c3inyz2h8n3ich5kvv10cv7gdhp-php-7.2.7-dev/include/php/ext/apcu': Permission denied
make: [Makefile:97: install-headers] Error 1 (ignored)
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/31g0yrirpa7rkw8f4yz3xvy2a4hvdm9g-php-apcu-5.1.11/lib
patching script interpreter paths in /nix/store/31g0yrirpa7rkw8f4yz3xvy2a4hvdm9g-php-apcu-5.1.11
/nix/store/31g0yrirpa7rkw8f4yz3xvy2a4hvdm9g-php-apcu-5.1.11
/nix/store/31g0yrirpa7rkw8f4yz3xvy2a4hvdm9g-php-apcu-5.1.11
/nix/store/0giybms6yzlh8rrhjzmlk0a0hnwakpbh-php-apcu-4.0.11
```
