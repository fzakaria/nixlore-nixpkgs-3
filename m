From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.javalib: 2.3.4 -> 2.3.5
Date: Tue, 14 Aug 2018 08:52:00 +0000
Message-ID: <45016.c412801765@nixpkgs.nixlore.dev>
In-Reply-To: <45016@nixpkgs.nixlore.dev>
References: <45016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45016#issuecomment-412801765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45016&attempt_id=981b43be-aee7-49dd-a50e-dc65a14a79b0)

Attempted: ocamlPackages.sawja

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7x0v5nn7lly7iwj6vxbgjx21glg21yqz-ocaml4.06.1-sawja-1.5.3
shrinking /nix/store/7x0v5nn7lly7iwj6vxbgjx21glg21yqz-ocaml4.06.1-sawja-1.5.3/lib/ocaml/4.06.1/site-lib/sawja/sawja_pack.o
wrong ELF type
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7x0v5nn7lly7iwj6vxbgjx21glg21yqz-ocaml4.06.1-sawja-1.5.3/lib
patching script interpreter paths in /nix/store/7x0v5nn7lly7iwj6vxbgjx21glg21yqz-ocaml4.06.1-sawja-1.5.3
checking for references to /build in /nix/store/7x0v5nn7lly7iwj6vxbgjx21glg21yqz-ocaml4.06.1-sawja-1.5.3...
wrong ELF type
/nix/store/7x0v5nn7lly7iwj6vxbgjx21glg21yqz-ocaml4.06.1-sawja-1.5.3
```
