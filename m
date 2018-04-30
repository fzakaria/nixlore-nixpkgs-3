From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: 52.6.0 -> 52.7.4
Date: Mon, 30 Apr 2018 18:30:12 +0000
Message-ID: <39736.c385487462@nixpkgs.nixlore.dev>
In-Reply-To: <39736@nixpkgs.nixlore.dev>
References: <39736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39736#issuecomment-385487462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39736&attempt_id=b6c38d2d-edc9-4511-bfb8-e4589fa24aaf)

Attempted: spidermonkey_52

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4
shrinking /nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4/bin/js52
shrinking /nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4/lib/libmozjs-52.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4/lib  /nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4/bin
patching script interpreter paths in /nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4
/nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4/bin/js52-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4...
/nix/store/q86kpryrz9l6bv2iwhwdncg3n0klx58c-spidermonkey-52.7.4
```
