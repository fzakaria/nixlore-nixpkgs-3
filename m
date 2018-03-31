From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 4.8 -> 4.9
Date: Sat, 31 Mar 2018 22:43:21 +0000
Message-ID: <38262.c377728662@nixpkgs.nixlore.dev>
In-Reply-To: <38262@nixpkgs.nixlore.dev>
References: <38262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38262#issuecomment-377728662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38262&attempt_id=61bf0234-937b-428b-aeb3-7a8c610e9c63)

Attempted: bftpd

Partial log (click to expand)
```
moving /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9/man to /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9
shrinking /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9/sbin/bftpd
gzipping man pages under /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9/sbin
patching script interpreter paths in /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9
checking for references to /build in /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9...
moving /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9/sbin/* to /nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9/bin
/nix/store/22swhqg3b1j8jxnlnndb9d4rhx5ajaam-bftpd-4.9
```
