From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Remove pkg/obj directory from the build outputs.
Date: Tue, 25 Sep 2018 08:37:42 +0000
Message-ID: <47260.c424255091@nixpkgs.nixlore.dev>
In-Reply-To: <47260@nixpkgs.nixlore.dev>
References: <47260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47260#issuecomment-424255091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47260&attempt_id=00b9d7cd-8fcb-4f98-ad80-5ce33273288d)

Attempted: docker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q4bwnmcdwlnv6pfzw7g75hhg2fah8y6x-docker-18.06.1-ce
shrinking /nix/store/q4bwnmcdwlnv6pfzw7g75hhg2fah8y6x-docker-18.06.1-ce/libexec/docker/docker
shrinking /nix/store/q4bwnmcdwlnv6pfzw7g75hhg2fah8y6x-docker-18.06.1-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/q4bwnmcdwlnv6pfzw7g75hhg2fah8y6x-docker-18.06.1-ce
checking for references to /build in /nix/store/q4bwnmcdwlnv6pfzw7g75hhg2fah8y6x-docker-18.06.1-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/dq09xbdbxfslnnnqicf7vyszvswsb8pg-docker-18.06.1-ce-man
gzipping man pages under /nix/store/dq09xbdbxfslnnnqicf7vyszvswsb8pg-docker-18.06.1-ce-man/share/man/
patching script interpreter paths in /nix/store/dq09xbdbxfslnnnqicf7vyszvswsb8pg-docker-18.06.1-ce-man
checking for references to /build in /nix/store/dq09xbdbxfslnnnqicf7vyszvswsb8pg-docker-18.06.1-ce-man...
/nix/store/q4bwnmcdwlnv6pfzw7g75hhg2fah8y6x-docker-18.06.1-ce
```
