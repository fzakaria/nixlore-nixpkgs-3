From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sun, 11 Nov 2018 03:37:41 +0000
Message-ID: <49676.c437641112@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437641112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=dcf74f7b-7a14-479d-8eeb-743e9ef18173)

Attempted: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
Successfully installed gin-config-0.1.1.2
/build/gin-config-0.1.1.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v2bpgmx1qy40a9id26njspx4qagdsnbb-python3.6-gin-config-0.1.1.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2bpgmx1qy40a9id26njspx4qagdsnbb-python3.6-gin-config-0.1.1.2/lib
patching script interpreter paths in /nix/store/v2bpgmx1qy40a9id26njspx4qagdsnbb-python3.6-gin-config-0.1.1.2
checking for references to /build in /nix/store/v2bpgmx1qy40a9id26njspx4qagdsnbb-python3.6-gin-config-0.1.1.2...
/nix/store/b11gmlsyk7jknbbdg580p7869kyw8ls4-python2.7-gin-config-0.1.1.2
/nix/store/v2bpgmx1qy40a9id26njspx4qagdsnbb-python3.6-gin-config-0.1.1.2
```
