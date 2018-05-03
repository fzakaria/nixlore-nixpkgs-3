From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.1 -> 1.10.2
Date: Thu, 03 May 2018 01:14:58 +0000
Message-ID: <39894.c386167437@nixpkgs.nixlore.dev>
In-Reply-To: <39894@nixpkgs.nixlore.dev>
References: <39894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39894#issuecomment-386167437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39894&attempt_id=b58cdaf7-9268-427c-86cd-0d07a25403a0)

Attempted: go

Partial log (click to expand)
```
cannot build derivation '/nix/store/gx3dwps6fw8agdfhy1ygahrpf7kd0zyi-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vhv3mb9507bnxb316lirfrmq2ic65i2f-Librpcsvc-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ddc2dj3jl01lk7ja8c8mchmn8jf5r913-mercurial-4.5.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/i1lkw9c5px6r7f36zha1c9ajrbdl5djd-top-osx-10.11.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/s01n99vshyxm7ilzjqd82xs43qkng0k2-system_cmds-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/87p1ds7argakcs9w4vczn4kqp1yk1hsm-top.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ifm9gn6wc3c2ijchl2w8nj1qy3skyz8w-sysctl.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/57xv470zpq0aq31wvjbi1bh08smfyac3-procps-compat.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cmr965wk1hsg4x253glhlvi35psb7kaa-go-1.10.2.drv': 21 dependencies couldn't be built
error: build of '/nix/store/cmr965wk1hsg4x253glhlvi35psb7kaa-go-1.10.2.drv' failed
```
