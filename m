From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscope: init at 1.4.1
Date: Thu, 12 Jul 2018 21:52:09 +0000
Message-ID: <43438.c404662403@nixpkgs.nixlore.dev>
In-Reply-To: <43438@nixpkgs.nixlore.dev>
References: <43438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43438#issuecomment-404662403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43438&attempt_id=d82cd21b-1211-40fb-b07b-052c66eb7d76)

Attempted: xscope

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xscope-1.4.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vk9sdihn1kinz07h2nb8xbx5r9x0vbzj-xscope-1.4.1
shrinking /nix/store/vk9sdihn1kinz07h2nb8xbx5r9x0vbzj-xscope-1.4.1/bin/xscope
gzipping man pages under /nix/store/vk9sdihn1kinz07h2nb8xbx5r9x0vbzj-xscope-1.4.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vk9sdihn1kinz07h2nb8xbx5r9x0vbzj-xscope-1.4.1/bin
patching script interpreter paths in /nix/store/vk9sdihn1kinz07h2nb8xbx5r9x0vbzj-xscope-1.4.1
checking for references to /build in /nix/store/vk9sdihn1kinz07h2nb8xbx5r9x0vbzj-xscope-1.4.1...
/nix/store/vk9sdihn1kinz07h2nb8xbx5r9x0vbzj-xscope-1.4.1
```
