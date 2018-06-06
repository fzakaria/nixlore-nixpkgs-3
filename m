From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix rWrapper on darwin
Date: Wed, 06 Jun 2018 22:11:52 +0000
Message-ID: <41606.c395230580@nixpkgs.nixlore.dev>
In-Reply-To: <41606@nixpkgs.nixlore.dev>
References: <41606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41606#issuecomment-395230580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41606&attempt_id=d7cd4dc4-0f48-4cb3-8794-f1ef26ea3c2b)

Attempted: rWrapper

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wjcrchq37cm9dgms8lg6iyspigbn4m68-R-3.5.0-wrapper
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjcrchq37cm9dgms8lg6iyspigbn4m68-R-3.5.0-wrapper/bin
patching script interpreter paths in /nix/store/wjcrchq37cm9dgms8lg6iyspigbn4m68-R-3.5.0-wrapper
checking for references to /build in /nix/store/wjcrchq37cm9dgms8lg6iyspigbn4m68-R-3.5.0-wrapper...
/nix/store/wjcrchq37cm9dgms8lg6iyspigbn4m68-R-3.5.0-wrapper
```
