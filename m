From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdo: 0.5.6 -> 0.5.7
Date: Wed, 28 Feb 2018 05:29:43 +0000
Message-ID: <36095.c369126489@nixpkgs.nixlore.dev>
In-Reply-To: <36095@nixpkgs.nixlore.dev>
References: <36095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36095#issuecomment-369126489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36095&attempt_id=4e98d50e-7909-4d61-9188-8d04f4ec0e0a)

Partial log (click to expand)
```
cp -p doc/xdo.1 "/nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7/share/man/man1"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7
shrinking /nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7/bin/xdo
gzipping man pages under /nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7/bin 
patching script interpreter paths in /nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7
checking for references to /tmp/nix-build-xdo-0.5.7.drv-0 in /nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7...
/nix/store/qbdnwwzhmilpjybrw73nn632d531w2n3-xdo-0.5.7
```
