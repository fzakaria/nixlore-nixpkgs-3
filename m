From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 14 Mar 2018 14:33:22 +0000
Message-ID: <30429.c373042449@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-373042449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=8dba6a58-53ba-435b-b852-2d7302bcaf0b)

Attempted: alot, gpgme

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nn1j6paanw073r8q411gcx8zwn5wnvhy-python2.7-alot-0.7
checking for references to /tmp/nix-build-python2.7-alot-0.7.drv-0 in /nix/store/nn1j6paanw073r8q411gcx8zwn5wnvhy-python2.7-alot-0.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/fjaqhmgc7yxqbyqjlaf2swqwla6xpxlr-python2.7-alot-0.7-man
gzipping man pages under /nix/store/fjaqhmgc7yxqbyqjlaf2swqwla6xpxlr-python2.7-alot-0.7-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/fjaqhmgc7yxqbyqjlaf2swqwla6xpxlr-python2.7-alot-0.7-man
checking for references to /tmp/nix-build-python2.7-alot-0.7.drv-0 in /nix/store/fjaqhmgc7yxqbyqjlaf2swqwla6xpxlr-python2.7-alot-0.7-man...
wrapping `/nix/store/nn1j6paanw073r8q411gcx8zwn5wnvhy-python2.7-alot-0.7/bin/.alot-wrapped'...
/nix/store/nn1j6paanw073r8q411gcx8zwn5wnvhy-python2.7-alot-0.7
/nix/store/5dq6wrkh2vh4kf8krv4hrd4bb27agx9i-gpgme-1.10.0
```
