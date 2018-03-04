From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-otp: 1.0.0 -> 1.1.0
Date: Sun, 04 Mar 2018 20:46:29 +0000
Message-ID: <36308.c370262507@nixpkgs.nixlore.dev>
In-Reply-To: <36308@nixpkgs.nixlore.dev>
References: <36308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36308#issuecomment-370262507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36308&attempt_id=cb4e6d39-be51-4288-a939-306ad14fe984)

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/34l290mly4wxam276lqky22ljm6ga6qp-pass-otp-1.1.0
gzipping man pages under /nix/store/34l290mly4wxam276lqky22ljm6ga6qp-pass-otp-1.1.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/34l290mly4wxam276lqky22ljm6ga6qp-pass-otp-1.1.0/lib 
patching script interpreter paths in /nix/store/34l290mly4wxam276lqky22ljm6ga6qp-pass-otp-1.1.0
/nix/store/34l290mly4wxam276lqky22ljm6ga6qp-pass-otp-1.1.0/lib/password-store/extensions/otp.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-pass-otp-1.1.0.drv-0 in /nix/store/34l290mly4wxam276lqky22ljm6ga6qp-pass-otp-1.1.0...
/nix/store/34l290mly4wxam276lqky22ljm6ga6qp-pass-otp-1.1.0
```
