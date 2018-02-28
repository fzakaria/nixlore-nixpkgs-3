From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Wed, 28 Feb 2018 19:54:51 +0000
Message-ID: <36127.c369362571@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-369362571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36127&attempt_id=cd05cb6c-73f4-4b9e-a62d-370f076cab7f)

Partial log (click to expand)
```
strange: no string table
shrinking /nix/store/94gaaa48lzk945wk2p43phcg69rlxiah-virtualbox-5.2.8/libexec/virtualbox/VBoxExtPackHelperApp
shrinking /nix/store/94gaaa48lzk945wk2p43phcg69rlxiah-virtualbox-5.2.8/libexec/virtualbox/VBoxXPCOMIPCD
shrinking RPATHs of ELF executables and libraries in /nix/store/cka0nq6blvh40fpz8kdxvix31nby7h57-virtualbox-5.2.8-modsrc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/cka0nq6blvh40fpz8kdxvix31nby7h57-virtualbox-5.2.8-modsrc
/nix/store/cka0nq6blvh40fpz8kdxvix31nby7h57-virtualbox-5.2.8-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-virtualbox-5.2.8.drv-0 in /nix/store/cka0nq6blvh40fpz8kdxvix31nby7h57-virtualbox-5.2.8-modsrc...
shrinking RPATHs of ELF executables and libraries in /nix/store/cka0nq6blvh40fpz8kdxvix31nby7h57-virtualbox-5.2.8-modsrc
postPatchMkspecs
```
