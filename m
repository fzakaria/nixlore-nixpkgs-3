From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.14.21 -> 2.15.1
Date: Wed, 10 Oct 2018 21:40:36 +0000
Message-ID: <48035.c428742601@nixpkgs.nixlore.dev>
In-Reply-To: <48035@nixpkgs.nixlore.dev>
References: <48035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48035#issuecomment-428742601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48035&attempt_id=14ec7cab-fc13-4fb8-842f-48d5f5fd9b20)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/agz0rgrzfggvb8rqff9fma1lcdmhrdkn-FlexGet-2.15.1
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/agz0rgrzfggvb8rqff9fma1lcdmhrdkn-FlexGet-2.15.1/lib  /nix/store/agz0rgrzfggvb8rqff9fma1lcdmhrdkn-FlexGet-2.15.1/bin
patching script interpreter paths in /nix/store/agz0rgrzfggvb8rqff9fma1lcdmhrdkn-FlexGet-2.15.1
checking for references to /build in /nix/store/agz0rgrzfggvb8rqff9fma1lcdmhrdkn-FlexGet-2.15.1...
wrapping `/nix/store/agz0rgrzfggvb8rqff9fma1lcdmhrdkn-FlexGet-2.15.1/bin/flexget-headless'...
wrapping `/nix/store/agz0rgrzfggvb8rqff9fma1lcdmhrdkn-FlexGet-2.15.1/bin/flexget'...
pytestcachePhase
```
