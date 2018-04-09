From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peg: 0.1.4 -> 0.1.18
Date: Mon, 09 Apr 2018 06:33:08 +0000
Message-ID: <38625.c379648533@nixpkgs.nixlore.dev>
In-Reply-To: <38625@nixpkgs.nixlore.dev>
References: <38625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38625#issuecomment-379648533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38625&attempt_id=8491fb5d-72bc-492b-aea6-051f98879a6d)

Attempted: peg

Partial log (click to expand)
```
strip /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18/bin/leg
mkdir -p /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18/man/man1
cp -p src/peg.1 /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18/man/man1/peg.1
post-installation fixup
moving /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18/man to /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18/share/man
gzipping man pages under /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18/bin
patching script interpreter paths in /nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18
/nix/store/0mb5zil0dvz1j7l89dyk6qvgc8n1x38r-peg-0.1.18
```
