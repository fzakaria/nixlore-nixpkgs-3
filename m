From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.55 -> 21.56
Date: Wed, 04 Jul 2018 06:53:27 +0000
Message-ID: <42998.c402381632@nixpkgs.nixlore.dev>
In-Reply-To: <42998@nixpkgs.nixlore.dev>
References: <42998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42998#issuecomment-402381632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42998&attempt_id=0539da10-1042-4b06-9a1f-b34011ffa654)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56/bin/mk_isdnhwdb
shrinking /nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56/bin/check_hd
shrinking /nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56/bin/hwinfo
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56/lib  /nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56/bin
patching script interpreter paths in /nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56
/nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56...
/nix/store/8gb420vna52d9psy1y9wd8n9j8hvxmv7-hwinfo-21.56
```
