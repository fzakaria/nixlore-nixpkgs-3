From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcalcli: use python3 i/o python2 so we can drop our overrides
Date: Mon, 08 Oct 2018 05:03:38 +0000
Message-ID: <48032.c427722592@nixpkgs.nixlore.dev>
In-Reply-To: <48032@nixpkgs.nixlore.dev>
References: <48032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48032#issuecomment-427722592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48032&attempt_id=5463569e-9737-446c-bac4-6baf4c919303)

Attempted: gcalcli

Partial log (click to expand)
```
Successfully installed gcalcli-4.0.0a4
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ffscscxrziiifspspcmbn08ikl0ylb2f-gcalcli-4.0.0a4
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffscscxrziiifspspcmbn08ikl0ylb2f-gcalcli-4.0.0a4/lib  /nix/store/ffscscxrziiifspspcmbn08ikl0ylb2f-gcalcli-4.0.0a4/bin
patching script interpreter paths in /nix/store/ffscscxrziiifspspcmbn08ikl0ylb2f-gcalcli-4.0.0a4
checking for references to /build in /nix/store/ffscscxrziiifspspcmbn08ikl0ylb2f-gcalcli-4.0.0a4...
wrapping `/nix/store/ffscscxrziiifspspcmbn08ikl0ylb2f-gcalcli-4.0.0a4/bin/gcalcli'...
/nix/store/ffscscxrziiifspspcmbn08ikl0ylb2f-gcalcli-4.0.0a4
```
