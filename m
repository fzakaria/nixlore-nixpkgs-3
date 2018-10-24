From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.foolscap: 0.12.6 -> 0.13.1
Date: Wed, 24 Oct 2018 13:44:25 +0000
Message-ID: <49012.c432661909@nixpkgs.nixlore.dev>
In-Reply-To: <49012@nixpkgs.nixlore.dev>
References: <49012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49012#issuecomment-432661909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49012&attempt_id=3e73fd44-0639-43b2-9c10-9447eb6b0561)

Attempted: python36Packages.foolscap

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1/lib  /nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1/bin
patching script interpreter paths in /nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1
checking for references to /build in /nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1...
wrapping `/nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1/bin/flogtool'...
wrapping `/nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1/bin/flappserver'...
wrapping `/nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1/bin/flappclient'...
running install tests
/nix/store/qd99jpfqh88y1950cliw3y31hg5iq9hz-python3.6-foolscap-0.13.1
```
