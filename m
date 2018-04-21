From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Automatic DNSSEC signatures & key schedule for nsd
Date: Sat, 21 Apr 2018 20:24:25 +0000
Message-ID: <31724.c383327181@nixpkgs.nixlore.dev>
In-Reply-To: <31724@nixpkgs.nixlore.dev>
References: <31724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31724#issuecomment-383327181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31724&attempt_id=46fb9928-d500-4e13-9a61-c3e78b206fa2)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8r9hg0zphxhvaw45h4yr21xs4zcys58m-bind-9.12.1-dnsutils/bin
patching script interpreter paths in /nix/store/8r9hg0zphxhvaw45h4yr21xs4zcys58m-bind-9.12.1-dnsutils
checking for references to /build in /nix/store/8r9hg0zphxhvaw45h4yr21xs4zcys58m-bind-9.12.1-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/n74ki0jgavjybv6yvq57sb9bfrsl6sm8-bind-9.12.1-host
shrinking /nix/store/n74ki0jgavjybv6yvq57sb9bfrsl6sm8-bind-9.12.1-host/bin/host
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n74ki0jgavjybv6yvq57sb9bfrsl6sm8-bind-9.12.1-host/bin
patching script interpreter paths in /nix/store/n74ki0jgavjybv6yvq57sb9bfrsl6sm8-bind-9.12.1-host
checking for references to /build in /nix/store/n74ki0jgavjybv6yvq57sb9bfrsl6sm8-bind-9.12.1-host...
/nix/store/z8db1l9sm7616a39l65lb90lv5dv2l4l-bind-9.12.1
```
