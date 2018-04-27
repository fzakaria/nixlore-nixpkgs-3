From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: propagate `curl` and `unzip` dependencies
Date: Fri, 27 Apr 2018 18:59:58 +0000
Message-ID: <39619.c385063978@nixpkgs.nixlore.dev>
In-Reply-To: <39619@nixpkgs.nixlore.dev>
References: <39619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39619#issuecomment-385063978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39619&attempt_id=b48ffc8b-7bc0-4b1b-a3cb-34a254d65a73)

Attempted: opam

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2
shrinking /nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2/bin/opam-admin
shrinking /nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2/bin/opam-installer
shrinking /nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2/bin/.opam-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2/bin
patching script interpreter paths in /nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2
checking for references to /build in /nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2...
/nix/store/86fw4jzi9hv9a3wj6d9mf62q1da1500i-opam-1.2.2
```
