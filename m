From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: 2.7 -> 2.8
Date: Tue, 20 Mar 2018 05:25:24 +0000
Message-ID: <37408.c374480225@nixpkgs.nixlore.dev>
In-Reply-To: <37408@nixpkgs.nixlore.dev>
References: <37408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37408#issuecomment-374480225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37408&attempt_id=40bbe5d7-e96a-4f1e-88e0-f1c7fd805de1)

Attempted: bash-completion

Partial log (click to expand)
```
         > $tmpfile && \
cat $tmpfile > \
    /nix/store/4a1x82ys377f3rs8spjhm39vv5gn4gqx-bash-completion-2.8/share/cmake/bash-completion/bash-completion-config.cmake && \
rm $tmpfile
make[3]: Leaving directory '/private/tmp/nix-build-bash-completion-2.8.drv-0/bash-completion-2.8'
make[2]: Leaving directory '/private/tmp/nix-build-bash-completion-2.8.drv-0/bash-completion-2.8'
make[1]: Leaving directory '/private/tmp/nix-build-bash-completion-2.8.drv-0/bash-completion-2.8'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4a1x82ys377f3rs8spjhm39vv5gn4gqx-bash-completion-2.8
```
