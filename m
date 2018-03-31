From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: 1.10 -> 1.10.1, g_1_9: 1.9.4 -> 1.9.5
Date: Sat, 31 Mar 2018 16:10:49 +0000
Message-ID: <38233.c377703835@nixpkgs.nixlore.dev>
In-Reply-To: <38233@nixpkgs.nixlore.dev>
References: <38233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38233#issuecomment-377703835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38233&attempt_id=d437422a-4392-4d64-892f-464775e5c12a)

Attempted: gopass, docker, prometheus

Partial log (click to expand)
```
shrinking /nix/store/b39yib2lzarb2crdk34zg6ryq5nkhbgd-docker-18.03.0-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/b39yib2lzarb2crdk34zg6ryq5nkhbgd-docker-18.03.0-ce
checking for references to /build in /nix/store/b39yib2lzarb2crdk34zg6ryq5nkhbgd-docker-18.03.0-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/jjkjfljx6l0zvcj3l3v6clf3wdq3m5xz-docker-18.03.0-ce-man
gzipping man pages under /nix/store/jjkjfljx6l0zvcj3l3v6clf3wdq3m5xz-docker-18.03.0-ce-man/share/man/
patching script interpreter paths in /nix/store/jjkjfljx6l0zvcj3l3v6clf3wdq3m5xz-docker-18.03.0-ce-man
checking for references to /build in /nix/store/jjkjfljx6l0zvcj3l3v6clf3wdq3m5xz-docker-18.03.0-ce-man...
/nix/store/49d3i06b6s4fdr894s5ar16mw1vjk2pc-gopass-1.6.11-bin
/nix/store/b39yib2lzarb2crdk34zg6ryq5nkhbgd-docker-18.03.0-ce
/nix/store/0zjs2xdsljsb4wm6y330q40l7ldwjylh-prometheus-1.8.1-bin
```
