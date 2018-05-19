From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: add {bash,zsh}-completion
Date: Sat, 19 May 2018 10:22:44 +0000
Message-ID: <40761.c390395459@nixpkgs.nixlore.dev>
In-Reply-To: <40761@nixpkgs.nixlore.dev>
References: <40761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40761#issuecomment-390395459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40761&attempt_id=f9922e8f-2562-49ae-b8e6-9a431c8c0e06)

Attempted: openshift

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n5q28b0v78lqg42alsb5fwy7cqlvp33i-openshift-origin-3.9.0
shrinking /nix/store/n5q28b0v78lqg42alsb5fwy7cqlvp33i-openshift-origin-3.9.0/bin/oc
shrinking /nix/store/n5q28b0v78lqg42alsb5fwy7cqlvp33i-openshift-origin-3.9.0/bin/openshift
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5q28b0v78lqg42alsb5fwy7cqlvp33i-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/n5q28b0v78lqg42alsb5fwy7cqlvp33i-openshift-origin-3.9.0
checking for references to /build in /nix/store/n5q28b0v78lqg42alsb5fwy7cqlvp33i-openshift-origin-3.9.0...
/nix/store/n5q28b0v78lqg42alsb5fwy7cqlvp33i-openshift-origin-3.9.0
```
