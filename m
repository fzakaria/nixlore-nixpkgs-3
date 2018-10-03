From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 0.28.1 -> 0.29.0
Date: Wed, 03 Oct 2018 20:35:04 +0000
Message-ID: <47765.c426791906@nixpkgs.nixlore.dev>
In-Reply-To: <47765@nixpkgs.nixlore.dev>
References: <47765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47765#issuecomment-426791906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47765&attempt_id=03c509cd-43ea-4037-aec6-a3711d4336fa)

Attempted: minikube

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lad559bw9a37d7smzlaxx4naz25izizy-minikube-0.29.0-bin
shrinking /nix/store/lad559bw9a37d7smzlaxx4naz25izizy-minikube-0.29.0-bin/bin/minikube
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lad559bw9a37d7smzlaxx4naz25izizy-minikube-0.29.0-bin/bin
patching script interpreter paths in /nix/store/lad559bw9a37d7smzlaxx4naz25izizy-minikube-0.29.0-bin
checking for references to /build in /nix/store/lad559bw9a37d7smzlaxx4naz25izizy-minikube-0.29.0-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/lad559bw9a37d7smzlaxx4naz25izizy-minikube-0.29.0-bin
```
