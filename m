From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.16 -> 1.2.17
Date: Thu, 09 Aug 2018 18:15:49 +0000
Message-ID: <44753.c411849330@nixpkgs.nixlore.dev>
In-Reply-To: <44753@nixpkgs.nixlore.dev>
References: <44753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44753#issuecomment-411849330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44753&attempt_id=05b5770f-cfae-4744-80cf-42c786bd7491)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/bin/logctl
shrinking /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/bin/rscryutil
shrinking /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/sbin/rsyslogd
gzipping man pages under /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/lib  /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/bin  /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/sbin
patching script interpreter paths in /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0
checking for references to /build in /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0...
moving /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/sbin/* to /nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0/bin
/nix/store/qp34pp9xhnr1rzw76738p423c28hq9z2-rsyslog-8.37.0
```
