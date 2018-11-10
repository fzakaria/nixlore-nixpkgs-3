From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: 1.22.0 -> 1.23.1
Date: Sat, 10 Nov 2018 06:55:46 +0000
Message-ID: <50134.c437563460@nixpkgs.nixlore.dev>
In-Reply-To: <50134@nixpkgs.nixlore.dev>
References: <50134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50134#issuecomment-437563460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50134&attempt_id=e538bed5-3443-4f82-afa7-e4587b9ef9e4)

Attempted: docker_compose

Partial log (click to expand)
```
Successfully installed docker-compose-1.23.1
/build/docker-compose-1.23.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6y8pms02qsb0vp1pf935350caiyfpa9y-docker-compose-1.23.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6y8pms02qsb0vp1pf935350caiyfpa9y-docker-compose-1.23.1/lib  /nix/store/6y8pms02qsb0vp1pf935350caiyfpa9y-docker-compose-1.23.1/bin
patching script interpreter paths in /nix/store/6y8pms02qsb0vp1pf935350caiyfpa9y-docker-compose-1.23.1
checking for references to /build in /nix/store/6y8pms02qsb0vp1pf935350caiyfpa9y-docker-compose-1.23.1...
wrapping `/nix/store/6y8pms02qsb0vp1pf935350caiyfpa9y-docker-compose-1.23.1/bin/docker-compose'...
/nix/store/6y8pms02qsb0vp1pf935350caiyfpa9y-docker-compose-1.23.1
```
