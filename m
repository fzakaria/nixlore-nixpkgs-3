From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Pin go to 1.9
Date: Sun, 25 Feb 2018 17:34:58 +0000
Message-ID: <35539.c368327933@nixpkgs.nixlore.dev>
In-Reply-To: <35539@nixpkgs.nixlore.dev>
References: <35539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35539#issuecomment-368327933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35539&attempt_id=9dd25573-a8a9-46c8-8acf-d5128c8583b5)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j5nj3rs610f8r8cbpa1jv5zls945m8rm-docker-17.12.0-ce
shrinking /nix/store/j5nj3rs610f8r8cbpa1jv5zls945m8rm-docker-17.12.0-ce/libexec/docker/docker
shrinking /nix/store/j5nj3rs610f8r8cbpa1jv5zls945m8rm-docker-17.12.0-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/j5nj3rs610f8r8cbpa1jv5zls945m8rm-docker-17.12.0-ce
checking for references to /build in /nix/store/j5nj3rs610f8r8cbpa1jv5zls945m8rm-docker-17.12.0-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/mgl18fw8y425lvb9aj3axc5fv2cqm988-docker-17.12.0-ce-man
gzipping man pages under /nix/store/mgl18fw8y425lvb9aj3axc5fv2cqm988-docker-17.12.0-ce-man/share/man/
patching script interpreter paths in /nix/store/mgl18fw8y425lvb9aj3axc5fv2cqm988-docker-17.12.0-ce-man
checking for references to /build in /nix/store/mgl18fw8y425lvb9aj3axc5fv2cqm988-docker-17.12.0-ce-man...
/nix/store/j5nj3rs610f8r8cbpa1jv5zls945m8rm-docker-17.12.0-ce
```
