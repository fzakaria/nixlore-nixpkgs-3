From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmc-utils: 2015-11-18 -> 2018-03-27
Date: Mon, 20 Aug 2018 12:49:17 +0000
Message-ID: <45378.c414304982@nixpkgs.nixlore.dev>
In-Reply-To: <45378@nixpkgs.nixlore.dev>
References: <45378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45378#issuecomment-414304982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45378&attempt_id=3ba91ac4-0ed3-4f27-84a3-32547678ab44)

Attempted: mmc-utils

Partial log (click to expand)
```
install mmc /nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27
shrinking /nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27/bin/mmc
gzipping man pages under /nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27/bin
patching script interpreter paths in /nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27
checking for references to /build in /nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27...
/nix/store/4lgra652bl4y6vilxwypy51hrwi49nbr-mmc-utils-2018-03-27
```
