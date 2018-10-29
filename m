From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.foolscap: 0.12.6 -> 0.13.1
Date: Mon, 29 Oct 2018 11:04:49 +0000
Message-ID: <49012.c433870713@nixpkgs.nixlore.dev>
In-Reply-To: <49012@nixpkgs.nixlore.dev>
References: <49012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49012#issuecomment-433870713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49012&attempt_id=9e700a3a-e07f-4eb6-b65e-d662220958ed)

Attempted: python27Packages.foolscap

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1/lib  /nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1/bin
patching script interpreter paths in /nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1
checking for references to /build in /nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1...
wrapping `/nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1/bin/flappserver'...
wrapping `/nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1/bin/flogtool'...
wrapping `/nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1/bin/flappclient'...
running install tests
/nix/store/mwp97l9d1xvm2b583hm4yxa430kzhs3b-python2.7-foolscap-0.13.1
```
