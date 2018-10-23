From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: init at 1.1
Date: Tue, 23 Oct 2018 19:03:37 +0000
Message-ID: <46606.c432378151@nixpkgs.nixlore.dev>
In-Reply-To: <46606@nixpkgs.nixlore.dev>
References: <46606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46606#issuecomment-432378151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46606&attempt_id=29361232-3908-4ea5-906f-ca82b2e39674)

Attempted: mako

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1
shrinking /nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1/bin/mako
gzipping man pages under /nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1/bin
patching script interpreter paths in /nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1
/nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1/bin/makoctl: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1...
/nix/store/9hvcyv9gm3cg41y40b6cs9vbgxfni9md-mako-1.1
```
