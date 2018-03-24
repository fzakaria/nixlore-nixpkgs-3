From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.5.6 -> 1.5.7
Date: Sat, 24 Mar 2018 09:06:46 +0000
Message-ID: <37726.c375857930@nixpkgs.nixlore.dev>
In-Reply-To: <37726@nixpkgs.nixlore.dev>
References: <37726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37726#issuecomment-375857930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37726&attempt_id=815d31c6-28c3-4cd6-b459-0760572d796f)

Attempted: yoshimi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7
shrinking /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7/bin/yoshimi
shrinking /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7/lib/lv2/yoshimi.lv2/yoshimi_lv2.so
gzipping man pages under /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7/lib  /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7/bin
patching script interpreter paths in /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7
checking for references to /tmp/nix-build-yoshimi-1.5.7.drv-0 in /nix/store/w38jmsyh5nl51k4si5pb3y2cc296ydlj-yoshimi-1.5.7...
```
