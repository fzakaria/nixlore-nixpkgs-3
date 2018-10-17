From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 08:41:33 +0000
Message-ID: <48596.c430541647@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430541647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=1597f00d-04b0-4f82-9851-b41e423e2a3a)

Attempted: home-assistant, speedtest-cli

Partial log (click to expand)
```
/build/speedtest-cli-2.0.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5bc63g1z129ld9db71zxk8x8v221rq6s-python2.7-speedtest-cli-2.0.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5bc63g1z129ld9db71zxk8x8v221rq6s-python2.7-speedtest-cli-2.0.2/lib  /nix/store/5bc63g1z129ld9db71zxk8x8v221rq6s-python2.7-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/5bc63g1z129ld9db71zxk8x8v221rq6s-python2.7-speedtest-cli-2.0.2
checking for references to /build in /nix/store/5bc63g1z129ld9db71zxk8x8v221rq6s-python2.7-speedtest-cli-2.0.2...
wrapping `/nix/store/5bc63g1z129ld9db71zxk8x8v221rq6s-python2.7-speedtest-cli-2.0.2/bin/speedtest'...
/nix/store/9gq556bbjsif5kwfiir9gxj993wnkak6-homeassistant-0.77.3
/nix/store/5bc63g1z129ld9db71zxk8x8v221rq6s-python2.7-speedtest-cli-2.0.2
```
