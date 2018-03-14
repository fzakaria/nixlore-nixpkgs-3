From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: 2.0.2 -> 2.0.4
Date: Wed, 14 Mar 2018 21:58:42 +0000
Message-ID: <37028.c373188851@nixpkgs.nixlore.dev>
In-Reply-To: <37028@nixpkgs.nixlore.dev>
References: <37028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37028#issuecomment-373188851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37028&attempt_id=dd3211e3-5924-4def-8d80-35dd5d5c70b1)

Attempted: itstool

Partial log (click to expand)
```
make[2]: Leaving directory '/build/itstool-2.0.4'
make[1]: Leaving directory '/build/itstool-2.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pg0jpmczm1gb3rzp3qfnnjl0xfd48nqz-itstool-2.0.4
gzipping man pages under /nix/store/pg0jpmczm1gb3rzp3qfnnjl0xfd48nqz-itstool-2.0.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pg0jpmczm1gb3rzp3qfnnjl0xfd48nqz-itstool-2.0.4/bin
patching script interpreter paths in /nix/store/pg0jpmczm1gb3rzp3qfnnjl0xfd48nqz-itstool-2.0.4
checking for references to /build in /nix/store/pg0jpmczm1gb3rzp3qfnnjl0xfd48nqz-itstool-2.0.4...
/nix/store/pg0jpmczm1gb3rzp3qfnnjl0xfd48nqz-itstool-2.0.4
```
