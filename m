From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.10 -> 1.4.15
Date: Thu, 15 Mar 2018 03:06:13 +0000
Message-ID: <37054.c373245988@nixpkgs.nixlore.dev>
In-Reply-To: <37054@nixpkgs.nixlore.dev>
References: <37054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37054#issuecomment-373245988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37054&attempt_id=6f0d91f0-f51e-4af5-9743-cb11fd65f9be)

Attempted: aws-sdk-cpp, nix

The following builds were skipped because they don't evaluate on aarch64-linux: hydra

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/znsa9cb0xc589bpvw2aiybjfnhhh304n-aws-sdk-cpp-1.4.15
checking for references to /build in /nix/store/znsa9cb0xc589bpvw2aiybjfnhhh304n-aws-sdk-cpp-1.4.15...
shrinking RPATHs of ELF executables and libraries in /nix/store/3ja7i09dhqghqc7zc5301vnbshda1chz-aws-sdk-cpp-1.4.15-dev
patching script interpreter paths in /nix/store/3ja7i09dhqghqc7zc5301vnbshda1chz-aws-sdk-cpp-1.4.15-dev
checking for references to /build in /nix/store/3ja7i09dhqghqc7zc5301vnbshda1chz-aws-sdk-cpp-1.4.15-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c9qpidmip2mm1q26aib62sqcyjpsbh73-aws-sdk-cpp-1.4.15-debug
patching script interpreter paths in /nix/store/c9qpidmip2mm1q26aib62sqcyjpsbh73-aws-sdk-cpp-1.4.15-debug
checking for references to /build in /nix/store/c9qpidmip2mm1q26aib62sqcyjpsbh73-aws-sdk-cpp-1.4.15-debug...
/nix/store/znsa9cb0xc589bpvw2aiybjfnhhh304n-aws-sdk-cpp-1.4.15
/nix/store/hqpnrs5w0b32q574p2c8mz71jlygi4fg-nix-2.0
```
