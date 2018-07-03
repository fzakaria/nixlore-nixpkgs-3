From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: 1.3.10.1 -> 1.3.12
Date: Tue, 03 Jul 2018 14:24:37 +0000
Message-ID: <42914.c402175694@nixpkgs.nixlore.dev>
In-Reply-To: <42914@nixpkgs.nixlore.dev>
References: <42914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42914#issuecomment-402175694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42914&attempt_id=e20f1dc4-042a-45a8-b1b9-4b30e7191a7d)

Attempted: xl2tpd

Partial log (click to expand)
```
shrinking /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/bin/pfc
shrinking /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/sbin/xl2tpd-control
shrinking /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/sbin/xl2tpd
gzipping man pages under /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/bin  /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/sbin
patching script interpreter paths in /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12
checking for references to /build in /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12...
moving /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/sbin/* to /nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12/bin
/nix/store/9gv76dd2an8pyd3dgkkw67wc7p53cvyy-xl2tpd-1.3.12
```
