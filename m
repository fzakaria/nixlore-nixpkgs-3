From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-piv-tool: 1.6.1 -> 1.6.2
Date: Thu, 20 Sep 2018 05:25:37 +0000
Message-ID: <46929.c423044221@nixpkgs.nixlore.dev>
In-Reply-To: <46929@nixpkgs.nixlore.dev>
References: <46929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46929#issuecomment-423044221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46929&attempt_id=d3661934-e01b-4061-89c0-645e7f0146a3)

Attempted: yubico-piv-tool

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-yubico-piv-tool-1.6.2.drv-0/yubico-piv-tool-1.6.2'
make[1]: Leaving directory '/private/tmp/nix-build-yubico-piv-tool-1.6.2.drv-0/yubico-piv-tool-1.6.2'
post-installation fixup
gzipping man pages under /nix/store/1a61vxj1fi10k37f16qqck6sqgi0iwq4-yubico-piv-tool-1.6.2/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1a61vxj1fi10k37f16qqck6sqgi0iwq4-yubico-piv-tool-1.6.2/lib  /nix/store/1a61vxj1fi10k37f16qqck6sqgi0iwq4-yubico-piv-tool-1.6.2/bin
patching script interpreter paths in /nix/store/1a61vxj1fi10k37f16qqck6sqgi0iwq4-yubico-piv-tool-1.6.2
/nix/store/1a61vxj1fi10k37f16qqck6sqgi0iwq4-yubico-piv-tool-1.6.2
```
