From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.60 -> 21.62
Date: Mon, 19 Nov 2018 14:33:33 +0000
Message-ID: <50727.c439912568@nixpkgs.nixlore.dev>
In-Reply-To: <50727@nixpkgs.nixlore.dev>
References: <50727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50727#issuecomment-439912568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50727&attempt_id=5bc8d693-4ca3-4fb6-835e-4f66351eab42)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62/bin/mk_isdnhwdb
shrinking /nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62/bin/check_hd
shrinking /nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62/bin/hwinfo
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62/lib  /nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62/bin
patching script interpreter paths in /nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62
/nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62...
/nix/store/pchzkjrn9lcs3hgls9wjp4ncm8ck7ala-hwinfo-21.62
```
