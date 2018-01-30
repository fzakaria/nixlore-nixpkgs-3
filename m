From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-edge: 17.12.0 -> 18.01.0
Date: Tue, 30 Jan 2018 14:06:17 +0000
Message-ID: <33746.r92569113@nixpkgs.nixlore.dev>
In-Reply-To: <33746@nixpkgs.nixlore.dev>
References: <33746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33746#pullrequestreview-92569113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33746)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/snkblyi32mp378gi7rzfk1hw2ymi76q7-docker-18.01.0-ce
shrinking /nix/store/snkblyi32mp378gi7rzfk1hw2ymi76q7-docker-18.01.0-ce/libexec/docker/docker
shrinking /nix/store/snkblyi32mp378gi7rzfk1hw2ymi76q7-docker-18.01.0-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/snkblyi32mp378gi7rzfk1hw2ymi76q7-docker-18.01.0-ce
checking for references to /build in /nix/store/snkblyi32mp378gi7rzfk1hw2ymi76q7-docker-18.01.0-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/8d23zbkf1vyjkwfjlmwjrz0mkj0y6qi7-docker-18.01.0-ce-man
gzipping man pages under /nix/store/8d23zbkf1vyjkwfjlmwjrz0mkj0y6qi7-docker-18.01.0-ce-man/share/man/
patching script interpreter paths in /nix/store/8d23zbkf1vyjkwfjlmwjrz0mkj0y6qi7-docker-18.01.0-ce-man
checking for references to /build in /nix/store/8d23zbkf1vyjkwfjlmwjrz0mkj0y6qi7-docker-18.01.0-ce-man...
/nix/store/snkblyi32mp378gi7rzfk1hw2ymi76q7-docker-18.01.0-ce
```
