From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.46 -> 5.49
Date: Thu, 06 Sep 2018 18:04:26 +0000
Message-ID: <46172.c419188356@nixpkgs.nixlore.dev>
In-Reply-To: <46172@nixpkgs.nixlore.dev>
References: <46172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46172#issuecomment-419188356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46172&attempt_id=6007a3d1-2198-4607-a280-2d63ab0fe596)

Attempted: stunnel

Partial log (click to expand)
```
*********************************************************
make[3]: Leaving directory '/private/tmp/nix-build-stunnel-5.49.drv-0/stunnel-5.49'
make[2]: Leaving directory '/private/tmp/nix-build-stunnel-5.49.drv-0/stunnel-5.49'
make[1]: Leaving directory '/private/tmp/nix-build-stunnel-5.49.drv-0/stunnel-5.49'
post-installation fixup
gzipping man pages under /nix/store/g0ra84zk788nclr321lg0kd7lzm6bfn3-stunnel-5.49/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g0ra84zk788nclr321lg0kd7lzm6bfn3-stunnel-5.49/lib  /nix/store/g0ra84zk788nclr321lg0kd7lzm6bfn3-stunnel-5.49/bin
patching script interpreter paths in /nix/store/g0ra84zk788nclr321lg0kd7lzm6bfn3-stunnel-5.49
/nix/store/g0ra84zk788nclr321lg0kd7lzm6bfn3-stunnel-5.49
```
