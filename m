From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime: 10.1.0 -> 10.2.1
Date: Tue, 19 Jun 2018 16:09:48 +0000
Message-ID: <42238.c398455858@nixpkgs.nixlore.dev>
In-Reply-To: <42238@nixpkgs.nixlore.dev>
References: <42238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42238#issuecomment-398455858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42238&attempt_id=6699ceef-a2c3-40c8-896b-f47db2995e83)

Attempted: wakatime

Partial log (click to expand)
```
Successfully installed wakatime-10.2.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lihb7asvlrmagrxfhl5ngn4cgx463fbl-wakatime-10.2.1
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lihb7asvlrmagrxfhl5ngn4cgx463fbl-wakatime-10.2.1/lib  /nix/store/lihb7asvlrmagrxfhl5ngn4cgx463fbl-wakatime-10.2.1/bin
patching script interpreter paths in /nix/store/lihb7asvlrmagrxfhl5ngn4cgx463fbl-wakatime-10.2.1
checking for references to /build in /nix/store/lihb7asvlrmagrxfhl5ngn4cgx463fbl-wakatime-10.2.1...
wrapping `/nix/store/lihb7asvlrmagrxfhl5ngn4cgx463fbl-wakatime-10.2.1/bin/wakatime'...
/nix/store/lihb7asvlrmagrxfhl5ngn4cgx463fbl-wakatime-10.2.1
```
