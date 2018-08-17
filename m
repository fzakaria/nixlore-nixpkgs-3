From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.0 -> 6.7.1
Date: Fri, 17 Aug 2018 10:21:32 +0000
Message-ID: <45232.c413823334@nixpkgs.nixlore.dev>
In-Reply-To: <45232@nixpkgs.nixlore.dev>
References: <45232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45232#issuecomment-413823334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45232&attempt_id=0d66d3cb-de22-4994-82de-fdf0b0f12df6)

Attempted: frostwire-bin

Partial log (click to expand)
```
shrinking /nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1/share/java/libSystemUtilitiesX86.so
shrinking /nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1/share/java/libjlibtorrentX86.so
shrinking /nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1/share/java/libjlibtorrent.so
shrinking /nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1/share/java/libSystemUtilities.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1/bin
patching script interpreter paths in /nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1
/nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1...
/nix/store/9m6ij7gda09yvn90gzsvqimby5z0n4as-frostwire-6.7.1
```
