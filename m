From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qcomicbook.
Date: Thu, 02 Aug 2018 03:23:20 +0000
Message-ID: <44074.c409793533@nixpkgs.nixlore.dev>
In-Reply-To: <44074@nixpkgs.nixlore.dev>
References: <44074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44074#issuecomment-409793533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44074&attempt_id=b8f6700e-1a2c-4dc0-9c3f-848e7e6df9cd)

Attempted: qcomicbook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y92zcyda9zfacmvqnpwn3as6yy0q8vqv-qcomicbook-0.9.1
shrinking /nix/store/y92zcyda9zfacmvqnpwn3as6yy0q8vqv-qcomicbook-0.9.1/bin/qcomicbook
gzipping man pages under /nix/store/y92zcyda9zfacmvqnpwn3as6yy0q8vqv-qcomicbook-0.9.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y92zcyda9zfacmvqnpwn3as6yy0q8vqv-qcomicbook-0.9.1/bin
patching script interpreter paths in /nix/store/y92zcyda9zfacmvqnpwn3as6yy0q8vqv-qcomicbook-0.9.1
checking for references to /build in /nix/store/y92zcyda9zfacmvqnpwn3as6yy0q8vqv-qcomicbook-0.9.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/y92zcyda9zfacmvqnpwn3as6yy0q8vqv-qcomicbook-0.9.1
```
