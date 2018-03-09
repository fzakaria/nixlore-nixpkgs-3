From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.9 -> 0.23.10
Date: Fri, 09 Mar 2018 14:26:58 +0000
Message-ID: <36653.c371826681@nixpkgs.nixlore.dev>
In-Reply-To: <36653@nixpkgs.nixlore.dev>
References: <36653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36653#issuecomment-371826681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36653&attempt_id=79a0cdc3-fd0d-42dd-81a7-50e5ad02cc3b)

Partial log (click to expand)
```
/nix/store/ghdcsrmkzpszvhi5dvfcwmm8ysjhsmrq-p11-kit-0.23.10/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-p11-kit-0.23.10.drv-0 in /nix/store/ghdcsrmkzpszvhi5dvfcwmm8ysjhsmrq-p11-kit-0.23.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/g5rc53qgs3hym288fwpzz6sniihwrv2w-p11-kit-0.23.10-dev
shrinking /nix/store/g5rc53qgs3hym288fwpzz6sniihwrv2w-p11-kit-0.23.10-dev/bin/p11-kit
shrinking /nix/store/g5rc53qgs3hym288fwpzz6sniihwrv2w-p11-kit-0.23.10-dev/bin/trust
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5rc53qgs3hym288fwpzz6sniihwrv2w-p11-kit-0.23.10-dev/lib  /nix/store/g5rc53qgs3hym288fwpzz6sniihwrv2w-p11-kit-0.23.10-dev/bin 
patching script interpreter paths in /nix/store/g5rc53qgs3hym288fwpzz6sniihwrv2w-p11-kit-0.23.10-dev
checking for references to /tmp/nix-build-p11-kit-0.23.10.drv-0 in /nix/store/g5rc53qgs3hym288fwpzz6sniihwrv2w-p11-kit-0.23.10-dev...
/nix/store/ghdcsrmkzpszvhi5dvfcwmm8ysjhsmrq-p11-kit-0.23.10
```
