From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: 0.11.8 -> 1.0.0
Date: Mon, 26 Feb 2018 07:14:24 +0000
Message-ID: <35646.c368410253@nixpkgs.nixlore.dev>
In-Reply-To: <35646@nixpkgs.nixlore.dev>
References: <35646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35646#issuecomment-368410253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35646&attempt_id=88abb74f-c29f-4202-b4c5-4f7d6e469d53)

Partial log (click to expand)
```
shrinking /nix/store/5kz0xk275mixqqxd75lqpnd2wpz6fjlm-fleet-1.0.0/bin/fleetctl
cannot find section .dynamic
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5kz0xk275mixqqxd75lqpnd2wpz6fjlm-fleet-1.0.0/bin
patching script interpreter paths in /nix/store/5kz0xk275mixqqxd75lqpnd2wpz6fjlm-fleet-1.0.0
head: write error: Broken pipe
checking for references to /build in /nix/store/5kz0xk275mixqqxd75lqpnd2wpz6fjlm-fleet-1.0.0...
cannot find section .dynamic
cannot find section .dynamic
/nix/store/5kz0xk275mixqqxd75lqpnd2wpz6fjlm-fleet-1.0.0
```
