From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: either fix or disable tests
Date: Tue, 17 Jul 2018 15:58:35 +0000
Message-ID: <43624.c405634534@nixpkgs.nixlore.dev>
In-Reply-To: <43624@nixpkgs.nixlore.dev>
References: <43624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43624#issuecomment-405634534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43624&attempt_id=de7a39bb-608b-4da6-9e9b-080dc688c535)

Attempted: git, gvfs, ilmbase, librdf, mdds, neon, neon_0_29, ruby

Partial log (click to expand)
```
/nix/store/1asp19pyqf4ssh0qzkzrqqmd0ykay4c3-gvfs-1.36.2/bin/gvfs-less: interpreter directive changed from "/bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-gvfs-1.36.2.drv-0 in /nix/store/1asp19pyqf4ssh0qzkzrqqmd0ykay4c3-gvfs-1.36.2...
/nix/store/l8mzgrr0q3lwnhcaiv2pw1smslrg60q6-git-2.18.0
/nix/store/1asp19pyqf4ssh0qzkzrqqmd0ykay4c3-gvfs-1.36.2
/nix/store/6rm78dnp3xs011v5ycam75j3f40lddvs-ilmbase-2.2.1
/nix/store/b5hrwhfga15izjw3sv41rya8sf8a5i8z-liblrdf-0.5.0
/nix/store/p70qwbsfn57v3nhqimx98sxiqh0z3ks2-mdds-1.3.1
/nix/store/pir9mz9fa3dwf1fm7w55fx5n6m7wkq9m-neon-0.30.2
/nix/store/k30jr2df7jdic1a2avknc4yqp3hnslxm-neon-0.29.6
/nix/store/rjkmpgj6lqbwvsw00z24b24j1g89fckc-ruby-2.4.4
```
