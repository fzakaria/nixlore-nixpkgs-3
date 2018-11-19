From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.11 -> 1.11.1
Date: Mon, 19 Nov 2018 20:57:39 +0000
Message-ID: <50725.c440039146@nixpkgs.nixlore.dev>
In-Reply-To: <50725@nixpkgs.nixlore.dev>
References: <50725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50725#issuecomment-440039146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50725&attempt_id=95f0d9be-0bda-4c9e-9da1-d3cb577dc2ee)

Attempted: jdupes

Partial log (click to expand)
```
test -e /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/bin || mkdir -p /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/bin
test -e /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/share/man/man1 || mkdir -p /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/share/man/man1
install  -m 0755        jdupes   /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/bin/jdupes
install  -m 0644                jdupes.1 /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/share/man/man1/jdupes.1
post-installation fixup
gzipping man pages under /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1/bin
patching script interpreter paths in /nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1
/nix/store/586wfqrdpg0z7a1i79wwm3dkdvjz5nr9-jdupes-1.11.1
```
