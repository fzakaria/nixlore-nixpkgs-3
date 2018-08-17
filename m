From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gdm: 2.28.2 -> 2.28.3
Date: Fri, 17 Aug 2018 07:45:07 +0000
Message-ID: <45207.c413785817@nixpkgs.nixlore.dev>
In-Reply-To: <45207@nixpkgs.nixlore.dev>
References: <45207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45207#issuecomment-413785817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45207&attempt_id=a6502382-ca9e-4389-bdf8-59b5db13d9df)

Attempted: gnome3.gdm

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/lib  /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/libexec  /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/bin  /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/sbin
patching script interpreter paths in /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3
/nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/etc/gdm/PreSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/etc/gdm/Init/Default: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/etc/gdm/PostLogin/Default.sample: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/etc/gdm/PostSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/etc/gdm/Xsession: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3...
moving /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/sbin/* to /nix/store/xjqmdrvdh0qf6213ar3xl00wynbrad3j-gdm-3.28.3/bin
```
