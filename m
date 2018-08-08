From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.singledispatch: move expression
Date: Wed, 08 Aug 2018 20:33:45 +0000
Message-ID: <44654.c411542900@nixpkgs.nixlore.dev>
In-Reply-To: <44654@nixpkgs.nixlore.dev>
References: <44654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44654#issuecomment-411542900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44654&attempt_id=c2a6e329-c0c5-4c3c-a257-5f93871a12ac)

Attempted: python2.pkgs.singledispatch, python3.pkgs.singledispatch

Partial log (click to expand)
```
Successfully installed singledispatch-3.4.0.3
/build/singledispatch-3.4.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3vxv4mb17q5nnax8klh378smv6agwq0i-python3.6-singledispatch-3.4.0.3
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vxv4mb17q5nnax8klh378smv6agwq0i-python3.6-singledispatch-3.4.0.3/lib
patching script interpreter paths in /nix/store/3vxv4mb17q5nnax8klh378smv6agwq0i-python3.6-singledispatch-3.4.0.3
checking for references to /build in /nix/store/3vxv4mb17q5nnax8klh378smv6agwq0i-python3.6-singledispatch-3.4.0.3...
/nix/store/dqqz3m0f63g2wk7lxc939j5cbz9hn5kb-python2.7-singledispatch-3.4.0.3
/nix/store/3vxv4mb17q5nnax8klh378smv6agwq0i-python3.6-singledispatch-3.4.0.3
```
