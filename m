From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aminal: init at 0.7.4
Date: Wed, 28 Nov 2018 20:12:44 +0000
Message-ID: <51163.c442588361@nixpkgs.nixlore.dev>
In-Reply-To: <51163@nixpkgs.nixlore.dev>
References: <51163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51163#issuecomment-442588361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51163&attempt_id=c90eac8f-3663-4e85-91b4-a7bcf5357ad4)

Attempted: aminal

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8zslpb5gzmhiwnymqi2f7nxv73dzv9qp-aminal-0.7.4-bin
shrinking /nix/store/8zslpb5gzmhiwnymqi2f7nxv73dzv9qp-aminal-0.7.4-bin/bin/aminal
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zslpb5gzmhiwnymqi2f7nxv73dzv9qp-aminal-0.7.4-bin/bin
patching script interpreter paths in /nix/store/8zslpb5gzmhiwnymqi2f7nxv73dzv9qp-aminal-0.7.4-bin
checking for references to /build in /nix/store/8zslpb5gzmhiwnymqi2f7nxv73dzv9qp-aminal-0.7.4-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/8zslpb5gzmhiwnymqi2f7nxv73dzv9qp-aminal-0.7.4-bin
```
