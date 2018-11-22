From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: tell Helm what version it is
Date: Thu, 22 Nov 2018 15:22:38 +0000
Message-ID: <50918.c441061426@nixpkgs.nixlore.dev>
In-Reply-To: <50918@nixpkgs.nixlore.dev>
References: <50918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50918#issuecomment-441061426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50918&attempt_id=52ad9de3-0db4-48e1-81fa-10ab94c2a02b)

Attempted: kubernetes-helm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin
shrinking /nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin/bin/rudder
shrinking /nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin/bin/tiller
shrinking /nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin/bin/helm
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin/bin
patching script interpreter paths in /nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin
checking for references to /build in /nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin...
/nix/store/2r0mkwcy2lpp88sq5a09m471h8h9lhcq-helm-2.11.0-bin
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
```
