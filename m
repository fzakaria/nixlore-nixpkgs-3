From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Remove pkg/obj directory from the build outputs.
Date: Tue, 25 Sep 2018 08:48:26 +0000
Message-ID: <47260.c424258266@nixpkgs.nixlore.dev>
In-Reply-To: <47260@nixpkgs.nixlore.dev>
References: <47260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47260#issuecomment-424258266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47260&attempt_id=79414cdd-1c62-48bf-b75e-cf7b4deb87e1)

Attempted: docker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sgjdr2vnkz00f3gqgq3pivc4n4ddfm91-docker-18.06.1-ce
shrinking /nix/store/sgjdr2vnkz00f3gqgq3pivc4n4ddfm91-docker-18.06.1-ce/libexec/docker/docker
shrinking /nix/store/sgjdr2vnkz00f3gqgq3pivc4n4ddfm91-docker-18.06.1-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/sgjdr2vnkz00f3gqgq3pivc4n4ddfm91-docker-18.06.1-ce
checking for references to /build in /nix/store/sgjdr2vnkz00f3gqgq3pivc4n4ddfm91-docker-18.06.1-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/sc5amzflnlkim5my2gv46rxfrkhdjf09-docker-18.06.1-ce-man
gzipping man pages under /nix/store/sc5amzflnlkim5my2gv46rxfrkhdjf09-docker-18.06.1-ce-man/share/man/
patching script interpreter paths in /nix/store/sc5amzflnlkim5my2gv46rxfrkhdjf09-docker-18.06.1-ce-man
checking for references to /build in /nix/store/sc5amzflnlkim5my2gv46rxfrkhdjf09-docker-18.06.1-ce-man...
/nix/store/sgjdr2vnkz00f3gqgq3pivc4n4ddfm91-docker-18.06.1-ce
```
