From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/70] Staging next
Date: Sat, 06 Oct 2018 11:09:00 +0000
Message-ID: <47964.c427565459@nixpkgs.nixlore.dev>
In-Reply-To: <47964@nixpkgs.nixlore.dev>
References: <47964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47964#issuecomment-427565459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47964&attempt_id=f25c0a5c-0877-4f82-bc49-312a78f3ea45)

Attempted: bison, boost, cairo, lz4, p11-kit, paxctl

Partial log (click to expand)
```
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqfay2b4mvaqi5hia9ymyqyxdsbf85wv-paxctl-0.9/sbin
patching script interpreter paths in /nix/store/jqfay2b4mvaqi5hia9ymyqyxdsbf85wv-paxctl-0.9
moving /nix/store/jqfay2b4mvaqi5hia9ymyqyxdsbf85wv-paxctl-0.9/sbin/* to /nix/store/jqfay2b4mvaqi5hia9ymyqyxdsbf85wv-paxctl-0.9/bin
/nix/store/k7x7qhaf4b53msrqnyzhlaqa9ayf56mw-bison-3.1
/nix/store/cg1i0sn83459rp7hcyfl7qmyyv7kirp5-boost-1.67_0
/nix/store/2iz3b2r1vcanlisljp5zydrajxn3ldyc-cairo-1.15.14
/nix/store/v9382qmn9z7l39bxjx4rg3ay9l6s2hys-lz4-1.8.3
/nix/store/27kn3bhnd2gir7fy29c6n8pc73m46va2-p11-kit-0.23.14
/nix/store/jqfay2b4mvaqi5hia9ymyqyxdsbf85wv-paxctl-0.9
```
