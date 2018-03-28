From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 16:59:25 +0000
Message-ID: <38008.c376959847@nixpkgs.nixlore.dev>
In-Reply-To: <38008@nixpkgs.nixlore.dev>
References: <38008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38008#issuecomment-376959847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38008&attempt_id=6a118dd4-8120-4de7-a6d8-bf544ebe13c9)

Attempted: mate.caja

Partial log (click to expand)
```
shrinking /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1/bin/.caja-file-management-properties-wrapped
shrinking /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1/bin/.caja-autorun-software-wrapped
shrinking /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1/bin/.caja-connect-server-wrapped
shrinking /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1/lib/libcaja-extension.so.1.4.0
gzipping man pages under /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1/lib  /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1/bin
patching script interpreter paths in /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1
checking for references to /build in /nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1...
/nix/store/1kf7cx7w434vqvpsdlwg3bfrbvjjsmd1-caja-1.20.1
```
