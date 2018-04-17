From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.15 -> 4.16
Date: Tue, 17 Apr 2018 13:11:02 +0000
Message-ID: <39052.c381986721@nixpkgs.nixlore.dev>
In-Reply-To: <39052@nixpkgs.nixlore.dev>
References: <39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39052#issuecomment-381986721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39052&attempt_id=4416bae9-ae8b-4733-af72-3bc50717df99)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16
shrinking /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16/sbin/ethtool
gzipping man pages under /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16/share/man/
strip is /nix/store/hbn8i7224ahsrrm6zas7vik7sl0lqjn6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16/sbin
patching script interpreter paths in /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16
checking for references to /build in /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16...
moving /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16/sbin/* to /nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16/bin
/nix/store/6kysg1pdjjn732nspk8fv76ysa296lsy-ethtool-4.16
```
