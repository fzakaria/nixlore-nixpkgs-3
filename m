From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauche: init at 0.9.5
Date: Sun, 20 May 2018 01:35:17 +0000
Message-ID: <40770.c390451220@nixpkgs.nixlore.dev>
In-Reply-To: <40770@nixpkgs.nixlore.dev>
References: <40770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40770#issuecomment-390451220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40770&attempt_id=939d5c2a-d403-4fd5-b047-cee8e19a76ec)

Attempted: gauche

Partial log (click to expand)
```
shrinking /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5/lib/gauche-0.9/0.9.5/x86_64-pc-linux-gnu/gauche-config
shrinking /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5/lib/libgauche-0.9.so.0.5
shrinking /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5/bin/gosh
shrinking /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5/bin/gauche-config
gzipping man pages under /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5/lib  /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5/bin
patching script interpreter paths in /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5
checking for references to /build in /nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5...
/nix/store/2vabmirkhpcqdvp9knb9gwgq8nixri2w-gauche-0.9.5
```
