From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: v0.3.2 -> v0.3.3
Date: Fri, 02 Nov 2018 02:07:46 +0000
Message-ID: <49619.c435248036@nixpkgs.nixlore.dev>
In-Reply-To: <49619@nixpkgs.nixlore.dev>
References: <49619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49619#issuecomment-435248036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49619&attempt_id=3f49f8e7-1be1-45d7-939d-cc22373f15d9)

Attempted: lightdm-mini-greeter

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a209dim1xiwjla2amnjjvx9jknnwfl43-lightdm-mini-greeter-0.3.3
shrinking /nix/store/a209dim1xiwjla2amnjjvx9jknnwfl43-lightdm-mini-greeter-0.3.3/bin/lightdm-mini-greeter
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a209dim1xiwjla2amnjjvx9jknnwfl43-lightdm-mini-greeter-0.3.3/bin
patching script interpreter paths in /nix/store/a209dim1xiwjla2amnjjvx9jknnwfl43-lightdm-mini-greeter-0.3.3
checking for references to /build in /nix/store/a209dim1xiwjla2amnjjvx9jknnwfl43-lightdm-mini-greeter-0.3.3...
/nix/store/a209dim1xiwjla2amnjjvx9jknnwfl43-lightdm-mini-greeter-0.3.3
```
