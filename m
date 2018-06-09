From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcsclite: fix URL for debian move to gitlab
Date: Sat, 09 Jun 2018 15:55:46 +0000
Message-ID: <41759.c395979501@nixpkgs.nixlore.dev>
In-Reply-To: <41759@nixpkgs.nixlore.dev>
References: <41759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41759#issuecomment-395979501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41759&attempt_id=eafe1916-2e9f-43f4-bfd1-2b29b80e2c81)

Attempted: pcsclite

Partial log (click to expand)
```
shrinking /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/lib/libpcscspy.so.0.0.0
shrinking /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/lib/libpcsclite.so.1.0.0
shrinking /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/sbin/pcscd
gzipping man pages under /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/lib  /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/bin  /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/sbin
patching script interpreter paths in /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23
/nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/bin/pcsc-spy: interpreter directive changed from " /usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
checking for references to /build in /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23...
moving /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/sbin/* to /nix/store/sznwk3b56g2h3zyliqnbz2v6lf7qhv32-pcsclite-1.8.23/bin
```
