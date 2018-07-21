From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.7.0 -> 1.7.1
Date: Sat, 21 Jul 2018 15:39:01 +0000
Message-ID: <43896.c406804660@nixpkgs.nixlore.dev>
In-Reply-To: <43896@nixpkgs.nixlore.dev>
References: <43896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43896#issuecomment-406804660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43896&attempt_id=d63faa5e-0d39-4b7d-9ca1-35daa6f8c0b2)

Attempted: znc

Partial log (click to expand)
```
shrinking /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1/lib/znc/adminlog.so
shrinking /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1/lib/znc/admindebug.so
shrinking /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1/bin/znc
gzipping man pages under /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1/lib  /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1/bin
patching script interpreter paths in /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1
/nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1...
/nix/store/ky2rbxlsq3sbd6wymag7f4mq6p9pkmxj-znc-1.7.1
```
