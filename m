From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: 1.3 -> 1.4
Date: Mon, 30 Apr 2018 21:43:08 +0000
Message-ID: <39758.c385537907@nixpkgs.nixlore.dev>
In-Reply-To: <39758@nixpkgs.nixlore.dev>
References: <39758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39758#issuecomment-385537907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39758&attempt_id=df0192c3-cc9a-4c03-bec0-b9430df6f0bd)

Attempted: lr

Partial log (click to expand)
```
install -m0644 _lr /nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4/share/zsh/site-functions
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4
shrinking /nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4/bin/lr
gzipping man pages under /nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4/bin
patching script interpreter paths in /nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4
checking for references to /build in /nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4...
/nix/store/d1rqsnlx4r17pawfknvvs7cafqqzdz9d-lr-1.4
```
