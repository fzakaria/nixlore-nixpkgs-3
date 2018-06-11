From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: Ensure references to go are removed from docker-containerd
Date: Mon, 11 Jun 2018 16:50:03 +0000
Message-ID: <41849.c396309988@nixpkgs.nixlore.dev>
In-Reply-To: <41849@nixpkgs.nixlore.dev>
References: <41849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41849#issuecomment-396309988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41849&attempt_id=2d0f0d1c-5afd-4635-bf1c-ec06002db43d)

Attempted: docker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l3d4gdcw5ii6800smwbs8mp9iv6vnm0m-docker-18.03.1-ce
shrinking /nix/store/l3d4gdcw5ii6800smwbs8mp9iv6vnm0m-docker-18.03.1-ce/libexec/docker/docker
shrinking /nix/store/l3d4gdcw5ii6800smwbs8mp9iv6vnm0m-docker-18.03.1-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/l3d4gdcw5ii6800smwbs8mp9iv6vnm0m-docker-18.03.1-ce
checking for references to /build in /nix/store/l3d4gdcw5ii6800smwbs8mp9iv6vnm0m-docker-18.03.1-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/3k0w9fb53inpqzz4qs8kvz82x8s73gk5-docker-18.03.1-ce-man
gzipping man pages under /nix/store/3k0w9fb53inpqzz4qs8kvz82x8s73gk5-docker-18.03.1-ce-man/share/man/
patching script interpreter paths in /nix/store/3k0w9fb53inpqzz4qs8kvz82x8s73gk5-docker-18.03.1-ce-man
checking for references to /build in /nix/store/3k0w9fb53inpqzz4qs8kvz82x8s73gk5-docker-18.03.1-ce-man...
/nix/store/l3d4gdcw5ii6800smwbs8mp9iv6vnm0m-docker-18.03.1-ce
```
