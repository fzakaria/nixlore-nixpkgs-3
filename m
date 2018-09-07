From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.1 -> 6.7.2
Date: Fri, 07 Sep 2018 05:46:24 +0000
Message-ID: <46283.c419329771@nixpkgs.nixlore.dev>
In-Reply-To: <46283@nixpkgs.nixlore.dev>
References: <46283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46283#issuecomment-419329771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46283&attempt_id=40c45fb7-3c41-4e8e-aa20-c640d92038b5)

Attempted: frostwire-bin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1cy7mqsl93ybknj7ybgyv7xm7hfs4hy-frostwire-6.7.2/bin
patching script interpreter paths in /nix/store/b1cy7mqsl93ybknj7ybgyv7xm7hfs4hy-frostwire-6.7.2
/nix/store/b1cy7mqsl93ybknj7ybgyv7xm7hfs4hy-frostwire-6.7.2/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/b1cy7mqsl93ybknj7ybgyv7xm7hfs4hy-frostwire-6.7.2
```
