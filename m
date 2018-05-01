From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.45 -> 4.46
Date: Tue, 01 May 2018 00:43:12 +0000
Message-ID: <39781.c385570633@nixpkgs.nixlore.dev>
In-Reply-To: <39781@nixpkgs.nixlore.dev>
References: <39781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39781#issuecomment-385570633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39781&attempt_id=999fef6b-7288-4faa-9f6b-c955abb7946b)

Attempted: di

Partial log (click to expand)
```
make[1]: Leaving directory '/build/di-4.46'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wdvxdixj41821zc1g73dlp7afdw4nfv-di-4.46
shrinking /nix/store/0wdvxdixj41821zc1g73dlp7afdw4nfv-di-4.46/bin/di
gzipping man pages under /nix/store/0wdvxdixj41821zc1g73dlp7afdw4nfv-di-4.46/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wdvxdixj41821zc1g73dlp7afdw4nfv-di-4.46/bin
patching script interpreter paths in /nix/store/0wdvxdixj41821zc1g73dlp7afdw4nfv-di-4.46
checking for references to /build in /nix/store/0wdvxdixj41821zc1g73dlp7afdw4nfv-di-4.46...
/nix/store/0wdvxdixj41821zc1g73dlp7afdw4nfv-di-4.46
```
