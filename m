From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: either fix or disable tests
Date: Tue, 17 Jul 2018 04:50:50 +0000
Message-ID: <43624.c405458694@nixpkgs.nixlore.dev>
In-Reply-To: <43624@nixpkgs.nixlore.dev>
References: <43624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43624#issuecomment-405458694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43624&attempt_id=e78c21d9-2044-4804-8211-8651cf2ed3b8)

Attempted: git, gvfs, ilmbase, librdf, mdds, neon, neon_0_29, ruby

Partial log (click to expand)
```
/nix/store/2h9m0h9hg0nnkaljymrjrk842ynxar1h-gvfs-1.36.2/bin/gvfs-mount: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2h9m0h9hg0nnkaljymrjrk842ynxar1h-gvfs-1.36.2...
/nix/store/h7qbp6wl7d5y8fjr4xj643h7mihxm4ik-git-2.17.1
/nix/store/2h9m0h9hg0nnkaljymrjrk842ynxar1h-gvfs-1.36.2
/nix/store/lz7lvmv38v4cr9pmkhbng1ry9k7hx00b-ilmbase-2.2.1
/nix/store/8vsizbp9y827j376gl1pzy7wpw9ah6s8-liblrdf-0.5.0
/nix/store/algg3pvwimgxc0sdfvrnk8n208pjv6jx-mdds-1.3.1
/nix/store/p780bx8di5zvzfnxassmyzf9nw1qrqcx-neon-0.30.2
/nix/store/377w6rwmb2mnn1sqczw4cxlwxm86dsk6-neon-0.29.6
/nix/store/ra2wzisr8lkvgkkvlx4sfrd0q9dqn9k5-ruby-2.4.4
```
