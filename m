From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.10.0 -> 1.11.0
Date: Fri, 11 May 2018 18:38:13 +0000
Message-ID: <40369.c388450382@nixpkgs.nixlore.dev>
In-Reply-To: <40369@nixpkgs.nixlore.dev>
References: <40369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40369#issuecomment-388450382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40369&attempt_id=1390f11f-9eb0-4de3-b377-47181b0ccd2e)

Attempted: powerline-go

Partial log (click to expand)
```
/private/tmp/nix-build-powerline-go-1.11.0.drv-0/go /private/tmp/nix-build-powerline-go-1.11.0.drv-0
/private/tmp/nix-build-powerline-go-1.11.0.drv-0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qdnddl12awx9wp8mqi967b8prhrwbi4i-powerline-go-1.11.0-bin/bin
patching script interpreter paths in /nix/store/qdnddl12awx9wp8mqi967b8prhrwbi4i-powerline-go-1.11.0-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/s6xc4jl6qfmz16vawcl0hr1qcrgf2p1s-powerline-go-1.11.0
/nix/store/s6xc4jl6qfmz16vawcl0hr1qcrgf2p1s-powerline-go-1.11.0/share/go/src/github.com/justjanne/powerline-go/generatePreview.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/qdnddl12awx9wp8mqi967b8prhrwbi4i-powerline-go-1.11.0-bin
```
