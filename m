From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: 2.0.2 -> 2.0.4
Date: Fri, 08 Jun 2018 12:52:02 +0000
Message-ID: <41685.c395751403@nixpkgs.nixlore.dev>
In-Reply-To: <41685@nixpkgs.nixlore.dev>
References: <41685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41685#issuecomment-395751403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41685&attempt_id=c91108b4-c028-4266-a03b-8e7a029f644d)

Attempted: itstool

Partial log (click to expand)
```
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/ajn4pram30blsj1lb18gn2kzlj1a4ys6-itstool-2.0.4/share/man/man1'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 itstool.1 '/nix/store/ajn4pram30blsj1lb18gn2kzlj1a4ys6-itstool-2.0.4/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-itstool-2.0.4.drv-0/itstool-2.0.4'
make[1]: Leaving directory '/private/tmp/nix-build-itstool-2.0.4.drv-0/itstool-2.0.4'
post-installation fixup
gzipping man pages under /nix/store/ajn4pram30blsj1lb18gn2kzlj1a4ys6-itstool-2.0.4/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ajn4pram30blsj1lb18gn2kzlj1a4ys6-itstool-2.0.4/bin
patching script interpreter paths in /nix/store/ajn4pram30blsj1lb18gn2kzlj1a4ys6-itstool-2.0.4
/nix/store/ajn4pram30blsj1lb18gn2kzlj1a4ys6-itstool-2.0.4
```
