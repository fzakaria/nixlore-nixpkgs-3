From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.2 -> 2.3.3
Date: Wed, 09 May 2018 19:08:29 +0000
Message-ID: <40238.c387844032@nixpkgs.nixlore.dev>
In-Reply-To: <40238@nixpkgs.nixlore.dev>
References: <40238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40238#issuecomment-387844032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40238&attempt_id=77c6dfa5-ba4f-492b-bccf-d7342289a5af)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3/bin/keepassxc-cli
shrinking /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3/bin/keepassxc-proxy
shrinking /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3/bin/keepassxc
gzipping man pages under /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3/lib  /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3
checking for references to /build in /nix/store/ln7yq8gw4f39dkwfzqry4q5ckr81f2cf-keepassxc-2.3.3...
postPatchMkspecs
postPatchMkspecs
```
