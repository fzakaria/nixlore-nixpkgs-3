From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.16 -> 4.17
Date: Tue, 19 Jun 2018 20:30:42 +0000
Message-ID: <42259.c398534989@nixpkgs.nixlore.dev>
In-Reply-To: <42259@nixpkgs.nixlore.dev>
References: <42259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42259#issuecomment-398534989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42259&attempt_id=b7ac6a0e-efd0-4310-801a-2082e6c816dd)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17
shrinking /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17/sbin/ethtool
gzipping man pages under /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17/sbin
patching script interpreter paths in /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17
checking for references to /build in /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17...
moving /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17/sbin/* to /nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17/bin
/nix/store/g5s91s2k4g26sw61l1jll3ly7sfm1hyj-ethtool-4.17
```
