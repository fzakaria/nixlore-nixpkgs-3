From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] irssi 1.0.7
Date: Thu, 15 Feb 2018 20:34:37 +0000
Message-ID: <35019.c366053199@nixpkgs.nixlore.dev>
In-Reply-To: <35019@nixpkgs.nixlore.dev>
References: <35019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35019#issuecomment-366053199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35019&attempt_id=459a390c-7f00-48fe-911e-0911f35cdf94)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/irssi-otr-v1.0.2-src'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6i085f78wpzwrkwgsp6y0gvwcgyy7zz8-irssi-otr-1.0.2
shrinking /nix/store/6i085f78wpzwrkwgsp6y0gvwcgyy7zz8-irssi-otr-1.0.2/lib/irssi/modules/libotr.so
stripping (with flags -S) in /nix/store/6i085f78wpzwrkwgsp6y0gvwcgyy7zz8-irssi-otr-1.0.2/lib
patching script interpreter paths in /nix/store/6i085f78wpzwrkwgsp6y0gvwcgyy7zz8-irssi-otr-1.0.2
checking for references to /build in /nix/store/6i085f78wpzwrkwgsp6y0gvwcgyy7zz8-irssi-otr-1.0.2...
/nix/store/nzkwhns1g2fpqhvzm68qy7bczlh0zvld-irssi-1.0.7
/nix/store/6i085f78wpzwrkwgsp6y0gvwcgyy7zz8-irssi-otr-1.0.2
```
