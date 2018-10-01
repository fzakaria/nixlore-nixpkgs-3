From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alacritty: 2018-08-30 -> 0.2.0 (backport)
Date: Mon, 01 Oct 2018 11:19:00 +0000
Message-ID: <47592.c425872286@nixpkgs.nixlore.dev>
In-Reply-To: <47592@nixpkgs.nixlore.dev>
References: <47592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47592#issuecomment-425872286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47592&attempt_id=bf1ef7d7-20d0-4453-be00-762fac9a540c)

Attempted: alacritty

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/l8kh4dbbkshgqi3bqcck0z4smvmcbpa6-alacritty-unstable-0.2.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8kh4dbbkshgqi3bqcck0z4smvmcbpa6-alacritty-unstable-0.2.0/bin
patching script interpreter paths in /nix/store/l8kh4dbbkshgqi3bqcck0z4smvmcbpa6-alacritty-unstable-0.2.0
checking for references to /build in /nix/store/l8kh4dbbkshgqi3bqcck0z4smvmcbpa6-alacritty-unstable-0.2.0...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vxcfmwpvkffzfvflnf8hsjlsw9gjmw8p-alacritty-unstable-0.2.0-terminfo
checking for references to /build in /nix/store/vxcfmwpvkffzfvflnf8hsjlsw9gjmw8p-alacritty-unstable-0.2.0-terminfo...
/nix/store/l8kh4dbbkshgqi3bqcck0z4smvmcbpa6-alacritty-unstable-0.2.0
```
