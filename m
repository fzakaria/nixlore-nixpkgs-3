From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_2_8: 2.8.0 -> 2.8.1
Date: Wed, 03 Oct 2018 15:24:32 +0000
Message-ID: <47769.c426678986@nixpkgs.nixlore.dev>
In-Reply-To: <47769@nixpkgs.nixlore.dev>
References: <47769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47769#issuecomment-426678986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47769&attempt_id=2afa1f34-7416-4249-8c9e-3cabe1ae6423)

Attempted: libressl_2_8

Partial log (click to expand)
```
gzipping man pages under /nix/store/0w7qd8mrbdyrd10qrp8zg4hfb84cpdln-libressl-2.8.1-man/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0w7qd8mrbdyrd10qrp8zg4hfb84cpdln-libressl-2.8.1-man
checking for references to /build in /nix/store/0w7qd8mrbdyrd10qrp8zg4hfb84cpdln-libressl-2.8.1-man...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
Moving /nix/store/s47a2qrac465igp0rgh6kq6dwpqqvfiv-libressl-2.8.1-bin/bin/nc to /nix/store/35yp9ahb7awbwfdz66wakqpbi7is0sn2-libressl-2.8.1-nc/bin/nc
rmdir: failed to remove '/nix/store/s47a2qrac465igp0rgh6kq6dwpqqvfiv-libressl-2.8.1-bin/bin': Directory not empty
Moving /nix/store/0w7qd8mrbdyrd10qrp8zg4hfb84cpdln-libressl-2.8.1-man/share/man/man1/nc.1.gz to /nix/store/35yp9ahb7awbwfdz66wakqpbi7is0sn2-libressl-2.8.1-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/0w7qd8mrbdyrd10qrp8zg4hfb84cpdln-libressl-2.8.1-man/share/man/man1': Directory not empty
/nix/store/s47a2qrac465igp0rgh6kq6dwpqqvfiv-libressl-2.8.1-bin
```
