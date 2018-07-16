From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-4.07: 4.07.0+rc1 -> 4.07.0
Date: Mon, 16 Jul 2018 19:28:48 +0000
Message-ID: <43635.c405354514@nixpkgs.nixlore.dev>
In-Reply-To: <43635@nixpkgs.nixlore.dev>
References: <43635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43635#issuecomment-405354514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43635&attempt_id=558b818f-e540-4400-9933-5e7109773275)

Attempted: ocaml-ng.ocamlPackages_latest.ocaml

Partial log (click to expand)
```
gzipping man pages under /nix/store/964n9axv8vdpxr07mzqqqafqph5pjny3-ocaml-4.07.0/share/man/
patching script interpreter paths in /nix/store/964n9axv8vdpxr07mzqqqafqph5pjny3-ocaml-4.07.0
/nix/store/964n9axv8vdpxr07mzqqqafqph5pjny3-ocaml-4.07.0/bin/ocaml-instr-report: interpreter directive changed from "/bin/awk -f" to "/nix/store/5rj1qia77wm6j68dwf49a30s8qyr6rqs-gawk-4.2.1/bin/awk -f"
/nix/store/964n9axv8vdpxr07mzqqqafqph5pjny3-ocaml-4.07.0/bin/ocaml-instr-graph: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/964n9axv8vdpxr07mzqqqafqph5pjny3-ocaml-4.07.0...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/964n9axv8vdpxr07mzqqqafqph5pjny3-ocaml-4.07.0
```
