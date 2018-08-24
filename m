From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxcfs: 3.0.1 -> 3.0.2
Date: Fri, 24 Aug 2018 09:18:33 +0000
Message-ID: <45561.c415703269@nixpkgs.nixlore.dev>
In-Reply-To: <45561@nixpkgs.nixlore.dev>
References: <45561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45561#issuecomment-415703269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45561&attempt_id=bf95b93d-df4a-47e4-b78a-5c501a7ffac4)

Attempted: lxcfs

Partial log (click to expand)
```
shrinking /nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2/lib/lxcfs/liblxcfs.so
shrinking /nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2/bin/lxcfs
gzipping man pages under /nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2/lib  /nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2/bin
patching script interpreter paths in /nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2
/nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2/share/lxcfs/lxc.mount.hook: interpreter directive changed from "/bin/sh -e" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -e"
/nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2/share/lxcfs/lxc.reboot.hook: interpreter directive changed from "/bin/sh -eu" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -eu"
checking for references to /build in /nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2...
/nix/store/4600jzvikaj1zb8v1a0w4wi9bzdqzg36-lxcfs-3.0.2
```
