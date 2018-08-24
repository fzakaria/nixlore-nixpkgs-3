From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.31.0 -> 0.32.0
Date: Fri, 24 Aug 2018 11:38:30 +0000
Message-ID: <45576.c415733879@nixpkgs.nixlore.dev>
In-Reply-To: <45576@nixpkgs.nixlore.dev>
References: <45576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45576#issuecomment-415733879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45576&attempt_id=374bd47f-157e-41a7-b8d4-86863616fe4d)

Attempted: gparted

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0
shrinking /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0/sbin/.gpartedbin-wrapped
gzipping man pages under /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0/bin  /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0/sbin
patching script interpreter paths in /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0
/nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0/bin/.gparted-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0...
moving /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0/sbin/* to /nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0/bin
/nix/store/njdqn2xwbg8lfa5x1y1iyam2k495agdl-gparted-0.32.0
```
