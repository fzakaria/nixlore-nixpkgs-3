From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.16.2 -> 2.17.4
Date: Fri, 23 Nov 2018 10:57:07 +0000
Message-ID: <50919.c441210978@nixpkgs.nixlore.dev>
In-Reply-To: <50919@nixpkgs.nixlore.dev>
References: <50919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50919#issuecomment-441210978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50919&attempt_id=e7b614e1-8247-4e26-b982-c5324409c4dd)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h7qjyfjwm30jxgwmb8gylwc8djrs88mn-FlexGet-2.17.14
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7qjyfjwm30jxgwmb8gylwc8djrs88mn-FlexGet-2.17.14/lib  /nix/store/h7qjyfjwm30jxgwmb8gylwc8djrs88mn-FlexGet-2.17.14/bin
patching script interpreter paths in /nix/store/h7qjyfjwm30jxgwmb8gylwc8djrs88mn-FlexGet-2.17.14
checking for references to /build in /nix/store/h7qjyfjwm30jxgwmb8gylwc8djrs88mn-FlexGet-2.17.14...
wrapping `/nix/store/h7qjyfjwm30jxgwmb8gylwc8djrs88mn-FlexGet-2.17.14/bin/flexget-headless'...
wrapping `/nix/store/h7qjyfjwm30jxgwmb8gylwc8djrs88mn-FlexGet-2.17.14/bin/flexget'...
pytestcachePhase
```
