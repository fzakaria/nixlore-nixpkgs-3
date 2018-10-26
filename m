From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] mosquitto: 1.4.14 ->1.5.3
Date: Fri, 26 Oct 2018 20:08:29 +0000
Message-ID: <49187.c433528567@nixpkgs.nixlore.dev>
In-Reply-To: <49187@nixpkgs.nixlore.dev>
References: <49187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49187#issuecomment-433528567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49187&attempt_id=ab7107db-9bb0-45c2-b24b-4d0f53baa948)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/bin/mosquitto_pub
shrinking /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/lib/libmosquittopp.so.1.5.3
shrinking /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/lib/libmosquitto.so.1.5.3
gzipping man pages under /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/lib  /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/bin  /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3
checking for references to /build in /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3...
moving /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/sbin/* to /nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3/bin
/nix/store/9kpy1bgz04sbnrrzh9r79kpfczbv6wb5-mosquitto-1.5.3
```
