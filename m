From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: allow sending mail when using opensmtpd
Date: Thu, 29 Mar 2018 19:31:29 +0000
Message-ID: <38067.c377346884@nixpkgs.nixlore.dev>
In-Reply-To: <38067@nixpkgs.nixlore.dev>
References: <38067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38067#issuecomment-377346884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38067&attempt_id=4c153e6c-d5f6-426e-95d2-d6c38e409cb4)

Attempted: mdadm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0
shrinking /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0/sbin/mdadm
shrinking /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0/sbin/mdmon
gzipping man pages under /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0/lib  /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0/sbin
patching script interpreter paths in /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0
checking for references to /build in /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0...
moving /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0/sbin/* to /nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0/bin
/nix/store/xzymic7fcjdcxw88v10j4amnyz09bl79-mdadm-4.0
```
