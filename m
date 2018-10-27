From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: use shared system-sendmail
Date: Sat, 27 Oct 2018 10:27:35 +0000
Message-ID: <49229.c433609085@nixpkgs.nixlore.dev>
In-Reply-To: <49229@nixpkgs.nixlore.dev>
References: <49229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49229#issuecomment-433609085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49229&attempt_id=b5b6e963-4ebb-4ea2-9553-4e8539789e2d)

Attempted: mdadm, opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0/sbin/mdmon
shrinking /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0/sbin/mdadm
gzipping man pages under /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0/lib  /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0/sbin
patching script interpreter paths in /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0
checking for references to /build in /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0...
moving /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0/sbin/* to /nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0/bin
/nix/store/hfxq5p84xi6m8lhl0d92jgp5hmvdgl5s-mdadm-4.0
/nix/store/qwd5xz5k043v5v11xm90zjkmpsnphj3v-opensmtpd-6.4.0p1
```
