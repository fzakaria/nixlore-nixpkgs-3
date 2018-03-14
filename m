From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.3 -> 3.5
Date: Wed, 14 Mar 2018 17:34:14 +0000
Message-ID: <36996.c373109446@nixpkgs.nixlore.dev>
In-Reply-To: <36996@nixpkgs.nixlore.dev>
References: <36996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36996#issuecomment-373109446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36996&attempt_id=9327e932-b5b4-415f-aa62-156693bc9098)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g2q5sbf3gfjrm20zdgzpdk1fd01w5yj7-googler-3.5
gzipping man pages under /nix/store/g2q5sbf3gfjrm20zdgzpdk1fd01w5yj7-googler-3.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2q5sbf3gfjrm20zdgzpdk1fd01w5yj7-googler-3.5/bin
patching script interpreter paths in /nix/store/g2q5sbf3gfjrm20zdgzpdk1fd01w5yj7-googler-3.5
/nix/store/g2q5sbf3gfjrm20zdgzpdk1fd01w5yj7-googler-3.5/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/g2q5sbf3gfjrm20zdgzpdk1fd01w5yj7-googler-3.5...
/nix/store/g2q5sbf3gfjrm20zdgzpdk1fd01w5yj7-googler-3.5
```
