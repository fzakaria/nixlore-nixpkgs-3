From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstat: 0.04.03 -> 0.04.04
Date: Tue, 19 Jun 2018 20:43:10 +0000
Message-ID: <42270.c398538843@nixpkgs.nixlore.dev>
In-Reply-To: <42270@nixpkgs.nixlore.dev>
References: <42270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42270#issuecomment-398538843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42270&attempt_id=c21387e6-d7f6-4819-9b01-0fb7484efc50)

Attempted: eventstat

Partial log (click to expand)
```
cp eventstat.8.gz /nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04
shrinking /nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04/bin/eventstat
gzipping man pages under /nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04/bin
patching script interpreter paths in /nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04
checking for references to /build in /nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04...
/nix/store/xfvwn0yf0mpld989r1812nnym48ly9ls-eventstat-0.04.04
```
