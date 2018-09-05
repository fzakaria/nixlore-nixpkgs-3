From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper, cc-wrapper: infer propagateDoc automatically
Date: Wed, 05 Sep 2018 21:48:59 +0000
Message-ID: <46119.c418892734@nixpkgs.nixlore.dev>
In-Reply-To: <46119@nixpkgs.nixlore.dev>
References: <46119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46119#issuecomment-418892734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46119&attempt_id=2390cb00-394f-4050-85e3-330b36d451f6)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/zf2q4xp1rsn76yafnqk4gn6qabxv3rxi-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/zf2q4xp1rsn76yafnqk4gn6qabxv3rxi-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/zf2q4xp1rsn76yafnqk4gn6qabxv3rxi-findutils-4.6.0/libexec  /nix/store/zf2q4xp1rsn76yafnqk4gn6qabxv3rxi-findutils-4.6.0/bin
checking for references to /build in /nix/store/zf2q4xp1rsn76yafnqk4gn6qabxv3rxi-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/5yhf7lm88vy6d7sk4rj3hjj0vrakwmap-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/5yhf7lm88vy6d7sk4rj3hjj0vrakwmap-findutils-4.6.0-info...
building '/nix/store/w5d4c3lnmyd96lpqdcq86hja0v473imi-stdenv-linux.drv'...
/nix/store/ihbnr7hbi3lwl0f8ws44wgxwm7h6s38v-stdenv-linux
```
