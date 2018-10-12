From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bump version 0.29.0 -> 0.30.0
Date: Fri, 12 Oct 2018 08:39:28 +0000
Message-ID: <48256.c429250501@nixpkgs.nixlore.dev>
In-Reply-To: <48256@nixpkgs.nixlore.dev>
References: <48256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48256#issuecomment-429250501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48256&attempt_id=60a52610-1b63-4dc6-9b1f-fb59633a69ec)

Attempted: minikube

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x4d0brkwvxvjgqhi9yhprpy0ks4a1rs9-minikube-0.30.0-bin
shrinking /nix/store/x4d0brkwvxvjgqhi9yhprpy0ks4a1rs9-minikube-0.30.0-bin/bin/minikube
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4d0brkwvxvjgqhi9yhprpy0ks4a1rs9-minikube-0.30.0-bin/bin
patching script interpreter paths in /nix/store/x4d0brkwvxvjgqhi9yhprpy0ks4a1rs9-minikube-0.30.0-bin
checking for references to /build in /nix/store/x4d0brkwvxvjgqhi9yhprpy0ks4a1rs9-minikube-0.30.0-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
```
