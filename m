From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add licenses: alsa[Utils,Tools,Oss], altermime
Date: Tue, 14 Aug 2018 13:01:34 +0000
Message-ID: <45023.c412863482@nixpkgs.nixlore.dev>
In-Reply-To: <45023@nixpkgs.nixlore.dev>
References: <45023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45023#issuecomment-412863482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45023&attempt_id=2cc9bea0-7982-40d1-b521-e3f5e2c2af47)

Attempted: alsaOss

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6
shrinking /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6/lib/libaoss.so.0.0.0
shrinking /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6/lib/libalsatoss.so.0.0.0
gzipping man pages under /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6/lib  /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6/bin
patching script interpreter paths in /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6
/nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6/bin/aoss: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6...
/nix/store/fpr6awi1p97jrb0kf7cbkfv2q3m0w33r-alsa-oss-1.1.6
```
