From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: 2.7.14 -> 2.7.15 (bugfix + security)
Date: Sat, 05 May 2018 12:39:39 +0000
Message-ID: <40005.c386802939@nixpkgs.nixlore.dev>
In-Reply-To: <40005@nixpkgs.nixlore.dev>
References: <40005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40005#issuecomment-386802939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40005&attempt_id=b2990240-3fb8-47a6-89cd-02cb11b1655c)

Attempted: python

Partial log (click to expand)
```
gzipping man pages under /nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15/share/man/
strip is /nix/store/pjfm07gclyzz5csx7kqdr4ji2gjzwizk-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15/lib  /nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15/bin
patching script interpreter paths in /nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15
/nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/42dfxz9b7g5fw5imvrkx4x2mh8sagk90-bash-4.4-p19/bin/sh"
/nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/42dfxz9b7g5fw5imvrkx4x2mh8sagk90-bash-4.4-p19/bin/sh"
/nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/42dfxz9b7g5fw5imvrkx4x2mh8sagk90-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15...
wrong ELF type
/nix/store/1gdlq877p5syba259c4zyrj9kc2iz26v-python-2.7.15
```
