From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docker: 3.2.1 -> 3.3.0
Date: Tue, 22 May 2018 08:26:43 +0000
Message-ID: <40857.c390906044@nixpkgs.nixlore.dev>
In-Reply-To: <40857@nixpkgs.nixlore.dev>
References: <40857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40857#issuecomment-390906044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40857&attempt_id=ae7c094b-a079-43eb-b6b2-d29f8b99a660)

Attempted: python2.pkgs.docker, python3.pkgs.docker

Partial log (click to expand)
```
Successfully installed docker-3.3.0
/build/docker-3.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gasngh5hrfavdmggpwykvvq84q7qxjyq-python3.6-docker-3.3.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gasngh5hrfavdmggpwykvvq84q7qxjyq-python3.6-docker-3.3.0/lib
patching script interpreter paths in /nix/store/gasngh5hrfavdmggpwykvvq84q7qxjyq-python3.6-docker-3.3.0
checking for references to /build in /nix/store/gasngh5hrfavdmggpwykvvq84q7qxjyq-python3.6-docker-3.3.0...
/nix/store/rjmscag26svaq5da5q3i9hbdyk0azf6j-python2.7-docker-3.3.0
/nix/store/gasngh5hrfavdmggpwykvvq84q7qxjyq-python3.6-docker-3.3.0
```
