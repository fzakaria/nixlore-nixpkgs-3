From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Add the kvm2 driver
Date: Fri, 27 Apr 2018 09:42:58 +0000
Message-ID: <39438.c384921118@nixpkgs.nixlore.dev>
In-Reply-To: <39438@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438#issuecomment-384921118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39438&attempt_id=1849f08c-727f-4628-affc-fc12f774a91c)

Attempted: minikube

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/knjdg75l9fzxhnyrr8jjrmgb68m4w22g-gpgme-1.11.1-dev/lib  /nix/store/knjdg75l9fzxhnyrr8jjrmgb68m4w22g-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/knjdg75l9fzxhnyrr8jjrmgb68m4w22g-gpgme-1.11.1-dev
/nix/store/knjdg75l9fzxhnyrr8jjrmgb68m4w22g-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/knjdg75l9fzxhnyrr8jjrmgb68m4w22g-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/850mma3fy260px98sqrpddwbqmc4b8d3-gpgme-1.11.1-info
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/850mma3fy260px98sqrpddwbqmc4b8d3-gpgme-1.11.1-info
checking for references to /build in /nix/store/850mma3fy260px98sqrpddwbqmc4b8d3-gpgme-1.11.1-info...
cannot build derivation '/nix/store/3n5klaks7a8n66zw0j24azvfslshpf8n-minikube-0.26.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3n5klaks7a8n66zw0j24azvfslshpf8n-minikube-0.26.0.drv' failed
```
