From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.9 -> 0.23.10
Date: Fri, 09 Mar 2018 15:12:14 +0000
Message-ID: <36653.c371840117@nixpkgs.nixlore.dev>
In-Reply-To: <36653@nixpkgs.nixlore.dev>
References: <36653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36653#issuecomment-371840117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36653&attempt_id=266c070e-2618-4682-b35f-dca5e843fb08)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vzk2mkxy79mwwpsqc5nil7xmc0lsbm2v-p11-kit-0.23.10
/nix/store/vzk2mkxy79mwwpsqc5nil7xmc0lsbm2v-p11-kit-0.23.10/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/vv3xi0yh8wfl8j2dd6nj5p7adskpgbdp-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-p11-kit-0.23.10.drv-0 in /nix/store/vzk2mkxy79mwwpsqc5nil7xmc0lsbm2v-p11-kit-0.23.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/6n5jl8v6lv0ahpnhqz5m2yrznlr5c225-p11-kit-0.23.10-dev
shrinking /nix/store/6n5jl8v6lv0ahpnhqz5m2yrznlr5c225-p11-kit-0.23.10-dev/bin/p11-kit
shrinking /nix/store/6n5jl8v6lv0ahpnhqz5m2yrznlr5c225-p11-kit-0.23.10-dev/bin/trust
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6n5jl8v6lv0ahpnhqz5m2yrznlr5c225-p11-kit-0.23.10-dev/lib  /nix/store/6n5jl8v6lv0ahpnhqz5m2yrznlr5c225-p11-kit-0.23.10-dev/bin 
patching script interpreter paths in /nix/store/6n5jl8v6lv0ahpnhqz5m2yrznlr5c225-p11-kit-0.23.10-dev
checking for references to /tmp/nix-build-p11-kit-0.23.10.drv-0 in /nix/store/6n5jl8v6lv0ahpnhqz5m2yrznlr5c225-p11-kit-0.23.10-dev...
```
