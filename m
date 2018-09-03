From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: 1.0.4 -> 1.0.5
Date: Mon, 03 Sep 2018 22:41:07 +0000
Message-ID: <46017.c418201297@nixpkgs.nixlore.dev>
In-Reply-To: <46017@nixpkgs.nixlore.dev>
References: <46017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46017#issuecomment-418201297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46017&attempt_id=6e223d2d-839b-4055-8479-709172362302)

Attempted: masscan

Partial log (click to expand)
```
install -pDm755 bin/masscan /nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5/bin/masscan
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5
shrinking /nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5/bin/.masscan-wrapped
gzipping man pages under /nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5/bin
patching script interpreter paths in /nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5
checking for references to /build in /nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5...
/nix/store/n32p8bi4qiczlrrmh950jjgff2l8cyhx-masscan-1.0.5
```
