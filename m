From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: 1.3 -> 1.4
Date: Mon, 30 Apr 2018 21:41:31 +0000
Message-ID: <39758.c385537544@nixpkgs.nixlore.dev>
In-Reply-To: <39758@nixpkgs.nixlore.dev>
References: <39758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39758#issuecomment-385537544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39758&attempt_id=f580c66e-ce1b-4500-844f-2cbe0f09106b)

Attempted: lr

Partial log (click to expand)
```
install -m0644 _lr /nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4/share/zsh/site-functions
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4
shrinking /nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4/bin/lr
gzipping man pages under /nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4/bin
patching script interpreter paths in /nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4
checking for references to /build in /nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4...
/nix/store/cwrqw239bf9kd1d82ljq7506j4ri4p8i-lr-1.4
```
