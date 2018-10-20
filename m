From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-machine-kvm: 0.8.2 -> 0.10.0, docker-machine-kvm2: use minikube source
Date: Sat, 20 Oct 2018 20:04:12 +0000
Message-ID: <48758.c431613854@nixpkgs.nixlore.dev>
In-Reply-To: <48758@nixpkgs.nixlore.dev>
References: <48758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48758#issuecomment-431613854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48758&attempt_id=6be1d295-1f32-46ec-9d3c-bac2183bf350)

Attempted: docker-machine-kvm, docker-machine-kvm2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7y7wvrlrkha23zfram53zcnl2smc48jm-docker-machine-kvm2-0.30.0-bin
shrinking /nix/store/7y7wvrlrkha23zfram53zcnl2smc48jm-docker-machine-kvm2-0.30.0-bin/bin/docker-machine-driver-kvm2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7y7wvrlrkha23zfram53zcnl2smc48jm-docker-machine-kvm2-0.30.0-bin/bin
patching script interpreter paths in /nix/store/7y7wvrlrkha23zfram53zcnl2smc48jm-docker-machine-kvm2-0.30.0-bin
checking for references to /build in /nix/store/7y7wvrlrkha23zfram53zcnl2smc48jm-docker-machine-kvm2-0.30.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/lbz6fln4klflnid7wl2lvpw1rmlwh3v8-docker-machine-kvm-0.10.0-bin
/nix/store/7y7wvrlrkha23zfram53zcnl2smc48jm-docker-machine-kvm2-0.30.0-bin
```
