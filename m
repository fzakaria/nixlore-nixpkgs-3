From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.1 -> 0.2
Date: Sun, 06 May 2018 18:23:00 +0000
Message-ID: <40035.c386900990@nixpkgs.nixlore.dev>
In-Reply-To: <40035@nixpkgs.nixlore.dev>
References: <40035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40035#issuecomment-386900990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40035&attempt_id=f0d37e7c-1682-48ee-aa40-15c4a21edb86)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2
shrinking /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2/libexec/iwd
shrinking /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2/bin/iwmon
shrinking /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2/bin/iwctl
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2/libexec  /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2/bin
patching script interpreter paths in /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2
checking for references to /build in /nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2...
/nix/store/4dsy0n9dlhgw2dllw5x9g8k6vpbbk51d-iwd-0.2
```
