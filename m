From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Helmfile updates (0.16.0 -> 0.19.0, use wrapProgram)
Date: Mon, 18 Jun 2018 20:40:47 +0000
Message-ID: <42099.c398188348@nixpkgs.nixlore.dev>
In-Reply-To: <42099@nixpkgs.nixlore.dev>
References: <42099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42099#issuecomment-398188348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42099&attempt_id=747b2ed0-acd8-48a6-b087-eace21c84f10)

Attempted: helmfile

Partial log (click to expand)
```
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g009hlai1jqp7q75n65ak4r2l821dp3z-helmfile-0.19.0-bin/bin
patching script interpreter paths in /nix/store/g009hlai1jqp7q75n65ak4r2l821dp3z-helmfile-0.19.0-bin
checking for references to /build in /nix/store/g009hlai1jqp7q75n65ak4r2l821dp3z-helmfile-0.19.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/8r9qhiszjfrzpfs7387rjjri0cs39msw-helmfile-0.19.0
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8r9qhiszjfrzpfs7387rjjri0cs39msw-helmfile-0.19.0
/nix/store/8r9qhiszjfrzpfs7387rjjri0cs39msw-helmfile-0.19.0/share/go/src/github.com/roboll/helmfile/test/integration/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/8r9qhiszjfrzpfs7387rjjri0cs39msw-helmfile-0.19.0...
/nix/store/g009hlai1jqp7q75n65ak4r2l821dp3z-helmfile-0.19.0-bin
```
