From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.9; tested on nixos
Date: Sat, 30 Jun 2018 21:58:47 +0000
Message-ID: <42826.c401568730@nixpkgs.nixlore.dev>
In-Reply-To: <42826@nixpkgs.nixlore.dev>
References: <42826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42826#issuecomment-401568730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42826&attempt_id=4a5fa887-e6b8-457a-a539-eb63eb3af87c)

Attempted: sbcl

Partial log (click to expand)
```
Documentation:
 man /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9/share/man/man1/sbcl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9
shrinking /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9/bin/sbcl
gzipping man pages under /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9/lib  /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9/bin
patching script interpreter paths in /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9
checking for references to /build in /nix/store/91kvnsrlkyrjy5skzccbm41fsf88ykn2-sbcl-1.4.9...
```
