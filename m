From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-piv-tool: 1.5.0 -> 1.6.1
Date: Fri, 24 Aug 2018 01:45:42 +0000
Message-ID: <45531.c415625703@nixpkgs.nixlore.dev>
In-Reply-To: <45531@nixpkgs.nixlore.dev>
References: <45531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45531#issuecomment-415625703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45531&attempt_id=2cc7619e-23e4-4003-a2bf-cea20e3608e5)

Attempted: yubico-piv-tool

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-yubico-piv-tool-1.6.1.drv-0/yubico-piv-tool-1.6.1'
make[1]: Leaving directory '/private/tmp/nix-build-yubico-piv-tool-1.6.1.drv-0/yubico-piv-tool-1.6.1'
post-installation fixup
gzipping man pages under /nix/store/ch9cpxvz3a0h8f635zz6i6df34c1gw4f-yubico-piv-tool-1.6.1/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/ch9cpxvz3a0h8f635zz6i6df34c1gw4f-yubico-piv-tool-1.6.1/lib  /nix/store/ch9cpxvz3a0h8f635zz6i6df34c1gw4f-yubico-piv-tool-1.6.1/bin
patching script interpreter paths in /nix/store/ch9cpxvz3a0h8f635zz6i6df34c1gw4f-yubico-piv-tool-1.6.1
/nix/store/ch9cpxvz3a0h8f635zz6i6df34c1gw4f-yubico-piv-tool-1.6.1
```
