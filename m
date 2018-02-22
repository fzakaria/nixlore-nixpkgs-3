From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_10: init at 1.10 and set as default
Date: Thu, 22 Feb 2018 11:53:26 +0000
Message-ID: <35330.c367657786@nixpkgs.nixlore.dev>
In-Reply-To: <35330@nixpkgs.nixlore.dev>
References: <35330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35330#issuecomment-367657786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35330&attempt_id=0fd3b5ee-cb1a-4c43-b177-c59b7a2f00b2)

Partial log (click to expand)
```
shrinking /nix/store/3szg0m3sc5g5sd3p68jdnxr8cv35zrl0-docker-17.12.0-ce/libexec/docker/docker
shrinking /nix/store/3szg0m3sc5g5sd3p68jdnxr8cv35zrl0-docker-17.12.0-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/3szg0m3sc5g5sd3p68jdnxr8cv35zrl0-docker-17.12.0-ce
checking for references to /tmp/nix-build-docker-17.12.0-ce.drv-0 in /nix/store/3szg0m3sc5g5sd3p68jdnxr8cv35zrl0-docker-17.12.0-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/y6bbxwbmnc6g0ywgwcxvcrirjsfx7zyw-docker-17.12.0-ce-man
gzipping man pages under /nix/store/y6bbxwbmnc6g0ywgwcxvcrirjsfx7zyw-docker-17.12.0-ce-man/share/man/
patching script interpreter paths in /nix/store/y6bbxwbmnc6g0ywgwcxvcrirjsfx7zyw-docker-17.12.0-ce-man
checking for references to /tmp/nix-build-docker-17.12.0-ce.drv-0 in /nix/store/y6bbxwbmnc6g0ywgwcxvcrirjsfx7zyw-docker-17.12.0-ce-man...
/nix/store/3szg0m3sc5g5sd3p68jdnxr8cv35zrl0-docker-17.12.0-ce
/nix/store/pldbxz1b9wkg41rgg8a5pwn9pwvv17m5-direnv-2.14.0-bin
```
