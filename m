From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-screensaver: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 04:18:12 +0000
Message-ID: <42483.c399727782@nixpkgs.nixlore.dev>
In-Reply-To: <42483@nixpkgs.nixlore.dev>
References: <42483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42483#issuecomment-399727782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42483&attempt_id=8cbf37f1-3b03-45da-a8b4-dea289ba6d45)

Attempted: mate.mate-screensaver

Partial log (click to expand)
```
shrinking /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/libexec/mate-screensaver/.slideshow-wrapped
shrinking /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/bin/.mate-screensaver-wrapped
shrinking /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/bin/.mate-screensaver-command-wrapped
shrinking /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/bin/.mate-screensaver-preferences-wrapped
gzipping man pages under /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/lib  /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/libexec  /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1/bin
patching script interpreter paths in /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1
checking for references to /build in /nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1...
/nix/store/hcdqnlsw5y04wav2d60k84spf1bmap30-mate-screensaver-1.20.1
```
