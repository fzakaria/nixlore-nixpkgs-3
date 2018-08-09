From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.16 -> 1.2.17
Date: Thu, 09 Aug 2018 18:21:09 +0000
Message-ID: <44753.c411850956@nixpkgs.nixlore.dev>
In-Reply-To: <44753@nixpkgs.nixlore.dev>
References: <44753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44753#issuecomment-411850956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44753&attempt_id=f818edf4-07d4-42b4-918c-c246757ac02d)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/lib/rsyslog/lmnet.so
shrinking /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/lib/rsyslog/lmzlibw.so
shrinking /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/lib/rsyslog/lmregexp.so
gzipping man pages under /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/lib  /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/bin  /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/sbin
patching script interpreter paths in /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0
checking for references to /build in /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0...
moving /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/sbin/* to /nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0/bin
/nix/store/3bld8g2365km6xj9l4pia70sf6b7frqy-rsyslog-8.37.0
```
