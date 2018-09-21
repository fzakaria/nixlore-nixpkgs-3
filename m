From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.09.10 -> 2018.09.18
Date: Fri, 21 Sep 2018 21:22:15 +0000
Message-ID: <47151.c423674406@nixpkgs.nixlore.dev>
In-Reply-To: <47151@nixpkgs.nixlore.dev>
References: <47151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47151#issuecomment-423674406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47151&attempt_id=6510b78f-65ed-4ecb-b322-aa59b8fb8094)

Attempted: python36Packages.youtube-dl, python27Packages.youtube-dl, mpv

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.9.18
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gs7rp4sqnlprri6pnsn7rs1sk9yslq18-python2.7-youtube-dl-2018.09.18
gzipping man pages under /nix/store/gs7rp4sqnlprri6pnsn7rs1sk9yslq18-python2.7-youtube-dl-2018.09.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gs7rp4sqnlprri6pnsn7rs1sk9yslq18-python2.7-youtube-dl-2018.09.18/lib  /nix/store/gs7rp4sqnlprri6pnsn7rs1sk9yslq18-python2.7-youtube-dl-2018.09.18/bin
patching script interpreter paths in /nix/store/gs7rp4sqnlprri6pnsn7rs1sk9yslq18-python2.7-youtube-dl-2018.09.18
checking for references to /build in /nix/store/gs7rp4sqnlprri6pnsn7rs1sk9yslq18-python2.7-youtube-dl-2018.09.18...
wrapping `/nix/store/gs7rp4sqnlprri6pnsn7rs1sk9yslq18-python2.7-youtube-dl-2018.09.18/bin/youtube-dl'...
```
