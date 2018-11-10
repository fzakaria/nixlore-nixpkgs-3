From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: rename from docker_compose, python3 by default
Date: Sat, 10 Nov 2018 14:40:39 +0000
Message-ID: <50176.c437588419@nixpkgs.nixlore.dev>
In-Reply-To: <50176@nixpkgs.nixlore.dev>
References: <50176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50176#issuecomment-437588419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50176&attempt_id=d2966e66-0efc-4e3c-9425-6a56b73e65a8)

Attempted: docker-compose

Partial log (click to expand)
```
Successfully installed docker-compose-1.23.1
/build/docker-compose-1.23.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2m6n55pqjyzmb5nwzhiw8x1h09zfc54q-docker-compose-1.23.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2m6n55pqjyzmb5nwzhiw8x1h09zfc54q-docker-compose-1.23.1/lib  /nix/store/2m6n55pqjyzmb5nwzhiw8x1h09zfc54q-docker-compose-1.23.1/bin
patching script interpreter paths in /nix/store/2m6n55pqjyzmb5nwzhiw8x1h09zfc54q-docker-compose-1.23.1
checking for references to /build in /nix/store/2m6n55pqjyzmb5nwzhiw8x1h09zfc54q-docker-compose-1.23.1...
wrapping `/nix/store/2m6n55pqjyzmb5nwzhiw8x1h09zfc54q-docker-compose-1.23.1/bin/docker-compose'...
/nix/store/2m6n55pqjyzmb5nwzhiw8x1h09zfc54q-docker-compose-1.23.1
```
