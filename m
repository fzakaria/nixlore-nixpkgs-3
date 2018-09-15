From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.0 -> 0.9.4
Date: Sat, 15 Sep 2018 00:04:32 +0000
Message-ID: <46662.c421513957@nixpkgs.nixlore.dev>
In-Reply-To: <46662@nixpkgs.nixlore.dev>
References: <46662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46662#issuecomment-421513957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46662&attempt_id=473ca670-6605-45d4-82bc-868501da8583)

Attempted: heptio-ark

Partial log (click to expand)
```
shrinking /nix/store/rm17v7r3a52nxxcscwvlijb595n7aygl-heptio-ark-0.9.4-bin/bin/ark-restic-restore-helper
cannot find section .dynamic
shrinking /nix/store/rm17v7r3a52nxxcscwvlijb595n7aygl-heptio-ark-0.9.4-bin/bin/ark
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rm17v7r3a52nxxcscwvlijb595n7aygl-heptio-ark-0.9.4-bin/bin
patching script interpreter paths in /nix/store/rm17v7r3a52nxxcscwvlijb595n7aygl-heptio-ark-0.9.4-bin
checking for references to /build in /nix/store/rm17v7r3a52nxxcscwvlijb595n7aygl-heptio-ark-0.9.4-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/rm17v7r3a52nxxcscwvlijb595n7aygl-heptio-ark-0.9.4-bin
```
