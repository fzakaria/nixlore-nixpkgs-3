From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20181018 -> 0.0.20181119
Date: Tue, 20 Nov 2018 09:12:34 +0000
Message-ID: <50833.c440198541@nixpkgs.nixlore.dev>
In-Reply-To: <50833@nixpkgs.nixlore.dev>
References: <50833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50833#issuecomment-440198541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50833&attempt_id=e7bb6f28-f186-4f83-a79e-10d440447e75)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119
shrinking /nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119/bin/wg
gzipping man pages under /nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119/lib  /nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119/bin
patching script interpreter paths in /nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119
/nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119...
/nix/store/i7jpwlfgjbgr9576ypx4b7373fpppwwh-wireguard-tools-0.0.20181119
```
