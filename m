From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: Add support for jpeg, png, more platforms
Date: Mon, 09 Apr 2018 13:46:24 +0000
Message-ID: <38119.c379757566@nixpkgs.nixlore.dev>
In-Reply-To: <38119@nixpkgs.nixlore.dev>
References: <38119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38119#issuecomment-379757566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38119&attempt_id=8069a9cb-a30f-40df-a9c7-23e7518e552f)

Attempted: tachyon

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qkb93lp1hasi0g86dll7k3qca8vs9agi-tachyon-0.99b2
shrinking /nix/store/qkb93lp1hasi0g86dll7k3qca8vs9agi-tachyon-0.99b2/bin/tachyon
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qkb93lp1hasi0g86dll7k3qca8vs9agi-tachyon-0.99b2/lib  /nix/store/qkb93lp1hasi0g86dll7k3qca8vs9agi-tachyon-0.99b2/bin
patching script interpreter paths in /nix/store/qkb93lp1hasi0g86dll7k3qca8vs9agi-tachyon-0.99b2
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/qkb93lp1hasi0g86dll7k3qca8vs9agi-tachyon-0.99b2...
/nix/store/qkb93lp1hasi0g86dll7k3qca8vs9agi-tachyon-0.99b2
```
