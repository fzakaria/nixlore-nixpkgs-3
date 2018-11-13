From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.420 -> 0.10.434
Date: Tue, 13 Nov 2018 17:23:08 +0000
Message-ID: <50306.c438358133@nixpkgs.nixlore.dev>
In-Reply-To: <50306@nixpkgs.nixlore.dev>
References: <50306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50306#issuecomment-438358133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50306&attempt_id=eaea491e-31e1-45f8-931a-9154cf2a67e4)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kz1mhipli4v3rcgi5gkd41a9skm6znpm-jackett-0.10.434
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kz1mhipli4v3rcgi5gkd41a9skm6znpm-jackett-0.10.434/bin
patching script interpreter paths in /nix/store/kz1mhipli4v3rcgi5gkd41a9skm6znpm-jackett-0.10.434
/nix/store/kz1mhipli4v3rcgi5gkd41a9skm6znpm-jackett-0.10.434/share/jackett-0.10.434/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kz1mhipli4v3rcgi5gkd41a9skm6znpm-jackett-0.10.434...
/nix/store/kz1mhipli4v3rcgi5gkd41a9skm6znpm-jackett-0.10.434
```
