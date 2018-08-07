From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: 1.0 -> 1.1.2
Date: Tue, 07 Aug 2018 22:35:26 +0000
Message-ID: <44641.c411224818@nixpkgs.nixlore.dev>
In-Reply-To: <44641@nixpkgs.nixlore.dev>
References: <44641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44641#issuecomment-411224818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44641&attempt_id=2801903f-1464-49d5-b09e-da149dc15f70)

Attempted: light

Partial log (click to expand)
```
help2man -h -h -v -V -N ./light | gzip - > light.1.gz
moving /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2/man to /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2
shrinking /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2/bin/light
gzipping man pages under /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2/bin
patching script interpreter paths in /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2
checking for references to /build in /nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2...
/nix/store/9d6gvag28rlzn9sxa4k2r539ppaly4mi-light-1.1.2
```
