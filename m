From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odoc: 1.2.0 -> 1.3.0
Date: Tue, 30 Oct 2018 20:36:23 +0000
Message-ID: <49466.c434460053@nixpkgs.nixlore.dev>
In-Reply-To: <49466@nixpkgs.nixlore.dev>
References: <49466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49466#issuecomment-434460053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49466&attempt_id=b6c1199f-dc8a-4d88-bd0a-c90fb682868c)

Attempted: ocamlPackages.odoc

Partial log (click to expand)
```
Processing file odoc.install as odoc.
post-installation fixup
moving /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0/doc to /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0
shrinking /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0/bin/odoc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0/lib  /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0/bin
patching script interpreter paths in /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0
checking for references to /build in /nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0...
/nix/store/xyi7cmk2p5jgbhyk4d9j2v20qa7h1iia-ocaml4.06.1-odoc-1.3.0
```
