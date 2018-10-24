From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipyparallel: 6.2.2 -> 6.2.3
Date: Wed, 24 Oct 2018 13:52:58 +0000
Message-ID: <49013.c432665725@nixpkgs.nixlore.dev>
In-Reply-To: <49013@nixpkgs.nixlore.dev>
References: <49013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49013#issuecomment-432665725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49013&attempt_id=2017d29f-31fc-4722-8228-599c08e35f98)

Attempted: python36Packages.ipyparallel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3/lib  /nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3/bin
patching script interpreter paths in /nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3
checking for references to /build in /nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3...
wrapping `/nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3/bin/ipengine'...
wrapping `/nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3/bin/ipcontroller'...
wrapping `/nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3/bin/ipcluster'...
/nix/store/88m888i37llhdisw9bzi367zqk1s8wdw-python3.6-ipyparallel-6.2.3
```
