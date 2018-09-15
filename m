From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: 2.0 -> 2.1
Date: Sat, 15 Sep 2018 00:30:26 +0000
Message-ID: <46624.c421516644@nixpkgs.nixlore.dev>
In-Reply-To: <46624@nixpkgs.nixlore.dev>
References: <46624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46624#issuecomment-421516644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46624&attempt_id=5ee8633b-9bc6-448f-8f60-6847d20614ca)

Attempted: libx86emu, hwinfo

Partial log (click to expand)
```
shrinking /nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56/bin/check_hd
shrinking /nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56/bin/hwinfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56/lib  /nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56/bin
patching script interpreter paths in /nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56
/nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56...
/nix/store/w413zbyrglw1bsm6pj1lryjc83j1lpr1-libx86emu-2.1
/nix/store/696jjjgw29gr3ff4lkgh2ad1jcy3hgar-hwinfo-21.56
```
