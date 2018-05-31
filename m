From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] procps-ng: 3.3.12 -> 3.3.15
Date: Thu, 31 May 2018 19:18:43 +0000
Message-ID: <41326.c393646705@nixpkgs.nixlore.dev>
In-Reply-To: <41326@nixpkgs.nixlore.dev>
References: <41326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41326#issuecomment-393646705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41326&attempt_id=3ba216ff-e07d-4040-80a2-fc87dd2226d4)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/bin/slabtop
shrinking /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/bin/watch
shrinking /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/bin/top
shrinking /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/sbin/sysctl
gzipping man pages under /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/lib  /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/bin  /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/sbin
patching script interpreter paths in /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12
checking for references to /build in /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12...
moving /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/sbin/* to /nix/store/08apj9n0ggqxrh923w25r7wvdr1izbs1-procps-3.3.12/bin
```
