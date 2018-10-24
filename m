From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.foolscap: 0.12.6 -> 0.13.1
Date: Wed, 24 Oct 2018 13:44:19 +0000
Message-ID: <49012.c432661875@nixpkgs.nixlore.dev>
In-Reply-To: <49012@nixpkgs.nixlore.dev>
References: <49012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49012#issuecomment-432661875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49012&attempt_id=158001ee-bd04-481c-833b-e890b0c8e751)

Attempted: python36Packages.foolscap

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1/lib  /nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1/bin
patching script interpreter paths in /nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1
checking for references to /build in /nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1...
wrapping `/nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1/bin/flappclient'...
wrapping `/nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1/bin/flogtool'...
wrapping `/nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1/bin/flappserver'...
running install tests
/nix/store/l61sxld598fsqc2mr9caj8y1zdplpgin-python3.6-foolscap-0.13.1
```
