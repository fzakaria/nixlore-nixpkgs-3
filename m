From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biboumi: 6.1 -> 7.2
Date: Thu, 08 Mar 2018 02:37:49 +0000
Message-ID: <36473.c371358925@nixpkgs.nixlore.dev>
In-Reply-To: <36473@nixpkgs.nixlore.dev>
References: <36473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36473#issuecomment-371358925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36473&attempt_id=c2da32b8-a6f2-493d-b97b-0b2184309379)

Partial log (click to expand)
```
-- Installing: /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2/etc/biboumi/policy.txt
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2
shrinking /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2/bin/biboumi
gzipping man pages under /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2/lib  /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2/bin 
patching script interpreter paths in /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2
checking for references to /tmp/nix-build-biboumi-7.2.drv-0 in /nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2...
/nix/store/ng1gidmaivbb5ngd4awq6wgraa55yjd5-biboumi-7.2
```
