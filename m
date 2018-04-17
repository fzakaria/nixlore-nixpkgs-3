From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.15 -> 4.16
Date: Tue, 17 Apr 2018 10:03:45 +0000
Message-ID: <39052.c381931552@nixpkgs.nixlore.dev>
In-Reply-To: <39052@nixpkgs.nixlore.dev>
References: <39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39052#issuecomment-381931552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39052&attempt_id=7afa4388-717a-4390-9f49-c7271ed5db68)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16
shrinking /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16/sbin/ethtool
gzipping man pages under /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16/sbin
patching script interpreter paths in /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16
checking for references to /build in /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16...
moving /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16/sbin/* to /nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16/bin
/nix/store/h36rnc1aw9w70qhdw7551zgs7x6m10h9-ethtool-4.16
```
