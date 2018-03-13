From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: fix build
Date: Tue, 13 Mar 2018 00:34:19 +0000
Message-ID: <36822.c372507215@nixpkgs.nixlore.dev>
In-Reply-To: <36822@nixpkgs.nixlore.dev>
References: <36822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36822#issuecomment-372507215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36822&attempt_id=09b73639-a879-4653-91e3-bb782562ce6b)

Attempted: rush

Partial log (click to expand)
```
shrinking /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/sbin/rush
shrinking /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/bin/rushwho
shrinking /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/bin/rushlast
gzipping man pages under /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/bin  /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/sbin
patching script interpreter paths in /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8
checking for references to /build in /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8...
moving /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/sbin/* to /nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8/bin
/nix/store/j38j0i7a2sf89fkcdsannalijj2nm8bx-rush-1.8
```
