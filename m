From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parity-beta: 2.0.1 -> 2.0.3, parity: 1.11.8 -> 1.11.10
Date: Thu, 06 Sep 2018 16:11:19 +0000
Message-ID: <46160.c419152490@nixpkgs.nixlore.dev>
In-Reply-To: <46160@nixpkgs.nixlore.dev>
References: <46160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46160#issuecomment-419152490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46160&attempt_id=a79fb7f6-7fa0-4ac6-858c-69838d8ab918)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kxm75wqdw9v9wqphakvq35kgjpia13zq-parity-2.0.3
shrinking /nix/store/kxm75wqdw9v9wqphakvq35kgjpia13zq-parity-2.0.3/bin/librlp_derive.so
shrinking /nix/store/kxm75wqdw9v9wqphakvq35kgjpia13zq-parity-2.0.3/bin/parity
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kxm75wqdw9v9wqphakvq35kgjpia13zq-parity-2.0.3/bin
patching script interpreter paths in /nix/store/kxm75wqdw9v9wqphakvq35kgjpia13zq-parity-2.0.3
checking for references to /build in /nix/store/kxm75wqdw9v9wqphakvq35kgjpia13zq-parity-2.0.3...
/nix/store/0krpzd9jd3k6scbwnq84fkxyam32nxjf-parity-1.11.10
/nix/store/kxm75wqdw9v9wqphakvq35kgjpia13zq-parity-2.0.3
```
