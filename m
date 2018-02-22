From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_10: init at 1.10 and set as default
Date: Thu, 22 Feb 2018 12:29:30 +0000
Message-ID: <35330.c367665864@nixpkgs.nixlore.dev>
In-Reply-To: <35330@nixpkgs.nixlore.dev>
References: <35330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35330#issuecomment-367665864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35330&attempt_id=d03a38ae-31a4-45dc-8304-adfd60d49e09)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vjahm2aib8is6y64r3a3jg6v3afiaq7b-docker-17.12.0-ce
shrinking /nix/store/vjahm2aib8is6y64r3a3jg6v3afiaq7b-docker-17.12.0-ce/libexec/docker/docker
shrinking /nix/store/vjahm2aib8is6y64r3a3jg6v3afiaq7b-docker-17.12.0-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/vjahm2aib8is6y64r3a3jg6v3afiaq7b-docker-17.12.0-ce
checking for references to /tmp/nix-build-docker-17.12.0-ce.drv-0 in /nix/store/vjahm2aib8is6y64r3a3jg6v3afiaq7b-docker-17.12.0-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/ynjwmmc7d81g00wfxbs8nc4prn1z3ksa-docker-17.12.0-ce-man
gzipping man pages under /nix/store/ynjwmmc7d81g00wfxbs8nc4prn1z3ksa-docker-17.12.0-ce-man/share/man/
patching script interpreter paths in /nix/store/ynjwmmc7d81g00wfxbs8nc4prn1z3ksa-docker-17.12.0-ce-man
checking for references to /tmp/nix-build-docker-17.12.0-ce.drv-0 in /nix/store/ynjwmmc7d81g00wfxbs8nc4prn1z3ksa-docker-17.12.0-ce-man...
/nix/store/vjahm2aib8is6y64r3a3jg6v3afiaq7b-docker-17.12.0-ce
```
