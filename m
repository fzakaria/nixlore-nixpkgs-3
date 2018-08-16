From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.39 -> 5.40
Date: Thu, 16 Aug 2018 18:38:32 +0000
Message-ID: <45128.c413644437@nixpkgs.nixlore.dev>
In-Reply-To: <45128@nixpkgs.nixlore.dev>
References: <45128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45128#issuecomment-413644437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45128&attempt_id=c1402bf6-8e52-4ec1-a362-261d5a11daa5)

Attempted: xscreensaver

Partial log (click to expand)
```
shrinking /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/bin/xscreensaver-getimage
shrinking /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/bin/xscreensaver-gl-helper
shrinking /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/bin/xscreensaver-demo
shrinking /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/bin/xscreensaver
gzipping man pages under /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/libexec  /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/bin
patching script interpreter paths in /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40
/nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40/libexec/xscreensaver/ljlatest: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sddz3663gs9jc5zykcg8h24hq5icbnab-xscreensaver-5.40...
```
