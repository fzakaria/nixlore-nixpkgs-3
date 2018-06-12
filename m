From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: use canonical src url
Date: Tue, 12 Jun 2018 00:09:03 +0000
Message-ID: <41869.c396424758@nixpkgs.nixlore.dev>
In-Reply-To: <41869@nixpkgs.nixlore.dev>
References: <41869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41869#issuecomment-396424758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41869&attempt_id=bea5f200-b4c0-41c0-876d-7486dd051c07)

Attempted: pcsclite

Partial log (click to expand)
```
shrinking /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/lib/libpcsclite.so.1.0.0
shrinking /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/lib/libpcscspy.so.0.0.0
gzipping man pages under /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/share/man/
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/lib  /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/bin  /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/sbin
patching script interpreter paths in /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23
/nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/bin/pcsc-spy: interpreter directive changed from " /usr/bin/python" to "/nix/store/l2bzfyyrhdkllnz85zp2nm2x1qzg47vl-python-2.7.15/bin/python"
checking for references to /build in /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23...
moving /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/sbin/* to /nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23/bin
/nix/store/7c5s2n8rjscswqrypkwn2sv6j5hq72cq-pcsclite-1.8.23
```
