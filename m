From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docker: 3.2.1 -> 3.3.0
Date: Tue, 22 May 2018 08:26:30 +0000
Message-ID: <40857.c390905973@nixpkgs.nixlore.dev>
In-Reply-To: <40857@nixpkgs.nixlore.dev>
References: <40857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40857#issuecomment-390905973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40857&attempt_id=7f7b5022-c010-4a67-8ebd-374d8770dbcd)

Attempted: python2.pkgs.docker, python3.pkgs.docker

Partial log (click to expand)
```
Successfully installed docker-3.3.0
/build/docker-3.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dcm124sa82s26fl04hniphv1xpf5k2sm-python3.6-docker-3.3.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dcm124sa82s26fl04hniphv1xpf5k2sm-python3.6-docker-3.3.0/lib
patching script interpreter paths in /nix/store/dcm124sa82s26fl04hniphv1xpf5k2sm-python3.6-docker-3.3.0
checking for references to /build in /nix/store/dcm124sa82s26fl04hniphv1xpf5k2sm-python3.6-docker-3.3.0...
/nix/store/xgq453yn16pkval63spb4lvys8chbs8q-python2.7-docker-3.3.0
/nix/store/dcm124sa82s26fl04hniphv1xpf5k2sm-python3.6-docker-3.3.0
```
