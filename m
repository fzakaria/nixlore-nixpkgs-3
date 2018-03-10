From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfe: 1.37 -> 1.42
Date: Sat, 10 Mar 2018 02:46:23 +0000
Message-ID: <36722.c371996641@nixpkgs.nixlore.dev>
In-Reply-To: <36722@nixpkgs.nixlore.dev>
References: <36722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36722#issuecomment-371996641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36722&attempt_id=68d16668-3757-402c-9138-5dbb69aedff6)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42
shrinking /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42/bin/xfe
shrinking /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42/bin/xfi
shrinking /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42/bin/xfw
shrinking /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42/bin/xfp
gzipping man pages under /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42/bin 
patching script interpreter paths in /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42
checking for references to /tmp/nix-build-xfe-1.42.drv-0 in /nix/store/b2qafj27yc2v401kgykcwvqy0gg3jz82-xfe-1.42...
```
