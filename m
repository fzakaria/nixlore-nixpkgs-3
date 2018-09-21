From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: install man page
Date: Fri, 21 Sep 2018 08:18:53 +0000
Message-ID: <47099.c423453660@nixpkgs.nixlore.dev>
In-Reply-To: <47099@nixpkgs.nixlore.dev>
References: <47099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47099#issuecomment-423453660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47099&attempt_id=00d383c7-3386-4995-8029-5f6497add1af)

Attempted: bat

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j7lin9x7jcck33k7rg0xm6jbgpjga9mv-bat-0.7.0
shrinking /nix/store/j7lin9x7jcck33k7rg0xm6jbgpjga9mv-bat-0.7.0/bin/bat
gzipping man pages under /nix/store/j7lin9x7jcck33k7rg0xm6jbgpjga9mv-bat-0.7.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7lin9x7jcck33k7rg0xm6jbgpjga9mv-bat-0.7.0/bin
patching script interpreter paths in /nix/store/j7lin9x7jcck33k7rg0xm6jbgpjga9mv-bat-0.7.0
checking for references to /build in /nix/store/j7lin9x7jcck33k7rg0xm6jbgpjga9mv-bat-0.7.0...
/nix/store/j7lin9x7jcck33k7rg0xm6jbgpjga9mv-bat-0.7.0
```
