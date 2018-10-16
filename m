From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.15.1 -> 2.16.2
Date: Tue, 16 Oct 2018 22:45:07 +0000
Message-ID: <48583.c430427279@nixpkgs.nixlore.dev>
In-Reply-To: <48583@nixpkgs.nixlore.dev>
References: <48583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48583#issuecomment-430427279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48583&attempt_id=4a945650-91be-4461-8707-9250c965a8fd)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fkhi81l0nf6d1ypwh5wsml1ffhgq0ckn-FlexGet-2.16.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkhi81l0nf6d1ypwh5wsml1ffhgq0ckn-FlexGet-2.16.2/lib  /nix/store/fkhi81l0nf6d1ypwh5wsml1ffhgq0ckn-FlexGet-2.16.2/bin
patching script interpreter paths in /nix/store/fkhi81l0nf6d1ypwh5wsml1ffhgq0ckn-FlexGet-2.16.2
checking for references to /build in /nix/store/fkhi81l0nf6d1ypwh5wsml1ffhgq0ckn-FlexGet-2.16.2...
wrapping `/nix/store/fkhi81l0nf6d1ypwh5wsml1ffhgq0ckn-FlexGet-2.16.2/bin/flexget-headless'...
wrapping `/nix/store/fkhi81l0nf6d1ypwh5wsml1ffhgq0ckn-FlexGet-2.16.2/bin/flexget'...
pytestcachePhase
```
