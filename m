From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedgnuplot: init at 1.49
Date: Thu, 28 Jun 2018 16:02:14 +0000
Message-ID: <42668.c401086180@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668#issuecomment-401086180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42668&attempt_id=97c45dd5-e7c0-4868-b800-4d79c11fb75a)

Attempted: feedgnuplot

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fr43khbrizdrgpvkpl1rzvdgv3i3lwvh-perl-feedgnuplot-1.49/lib  /nix/store/fr43khbrizdrgpvkpl1rzvdgv3i3lwvh-perl-feedgnuplot-1.49/bin
patching script interpreter paths in /nix/store/fr43khbrizdrgpvkpl1rzvdgv3i3lwvh-perl-feedgnuplot-1.49
checking for references to /build in /nix/store/fr43khbrizdrgpvkpl1rzvdgv3i3lwvh-perl-feedgnuplot-1.49...
shrinking RPATHs of ELF executables and libraries in /nix/store/p8l0h7fgz9cq5p9wyjjv4jiizind2yr2-perl-feedgnuplot-1.49-devdoc
gzipping man pages under /nix/store/p8l0h7fgz9cq5p9wyjjv4jiizind2yr2-perl-feedgnuplot-1.49-devdoc/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p8l0h7fgz9cq5p9wyjjv4jiizind2yr2-perl-feedgnuplot-1.49-devdoc
checking for references to /build in /nix/store/p8l0h7fgz9cq5p9wyjjv4jiizind2yr2-perl-feedgnuplot-1.49-devdoc...
/nix/store/fr43khbrizdrgpvkpl1rzvdgv3i3lwvh-perl-feedgnuplot-1.49
```
