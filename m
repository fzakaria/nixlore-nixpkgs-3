From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: fix fetcher and meta
Date: Wed, 03 Oct 2018 12:23:53 +0000
Message-ID: <47744.c426617845@nixpkgs.nixlore.dev>
In-Reply-To: <47744@nixpkgs.nixlore.dev>
References: <47744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47744#issuecomment-426617845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47744&attempt_id=d84004a8-f905-4649-b0b8-d786ccadf049)

Attempted: gitAndTools.stgit

Partial log (click to expand)
```
creating /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18/share/stgit/completion
copying stgit-completion.bash -> /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18/share/stgit/completion
running install_egg_info
Writing /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18/lib/python2.7/site-packages/stgit-unknown_version-py2.7.egg-info
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18/lib  /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18/bin
patching script interpreter paths in /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18
checking for references to /build in /nix/store/p8rhvnp2n9q2rw74ibxkk6lnqg5v40dc-stgit-0.18...
```
