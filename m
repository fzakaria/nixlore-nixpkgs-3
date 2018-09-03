From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-get: 0.3.1 -> 0.3.2
Date: Mon, 03 Sep 2018 18:19:13 +0000
Message-ID: <45975.c418172732@nixpkgs.nixlore.dev>
In-Reply-To: <45975@nixpkgs.nixlore.dev>
References: <45975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45975#issuecomment-418172732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45975&attempt_id=f4a467b1-d576-4e5b-b9d3-d443cf38d0d0)

Attempted: pirate-get

Partial log (click to expand)
```
Successfully installed pirate-get-0.3.2
/build/pirate-get-0.3.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q1plpas4k3nb1c8286miwmrrkaccmd8r-pirate-get-0.3.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1plpas4k3nb1c8286miwmrrkaccmd8r-pirate-get-0.3.2/lib  /nix/store/q1plpas4k3nb1c8286miwmrrkaccmd8r-pirate-get-0.3.2/bin
patching script interpreter paths in /nix/store/q1plpas4k3nb1c8286miwmrrkaccmd8r-pirate-get-0.3.2
checking for references to /build in /nix/store/q1plpas4k3nb1c8286miwmrrkaccmd8r-pirate-get-0.3.2...
wrapping `/nix/store/q1plpas4k3nb1c8286miwmrrkaccmd8r-pirate-get-0.3.2/bin/pirate-get'...
/nix/store/q1plpas4k3nb1c8286miwmrrkaccmd8r-pirate-get-0.3.2
```
