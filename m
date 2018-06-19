From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.16 -> 4.17
Date: Tue, 19 Jun 2018 19:01:52 +0000
Message-ID: <42259.c398509426@nixpkgs.nixlore.dev>
In-Reply-To: <42259@nixpkgs.nixlore.dev>
References: <42259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42259#issuecomment-398509426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42259&attempt_id=65a1e989-7bc6-436d-b7a5-256befc0460f)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17
shrinking /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17/sbin/ethtool
gzipping man pages under /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17/sbin
patching script interpreter paths in /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17
checking for references to /build in /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17...
moving /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17/sbin/* to /nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17/bin
/nix/store/kicsn1vbssv086b5dyzyvq03zbyy79s1-ethtool-4.17
```
