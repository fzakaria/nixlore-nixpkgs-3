From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc*: fix libgomp (OpenMP) to work w/musl, don't build DSO using initial-exec
Date: Tue, 25 Sep 2018 05:35:28 +0000
Message-ID: <47309.c424212990@nixpkgs.nixlore.dev>
In-Reply-To: <47309@nixpkgs.nixlore.dev>
References: <47309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47309#issuecomment-424212990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47309&attempt_id=72a6896f-d557-45f1-a440-f445ebb6f6e3)

Attempted: gcc, gcc7, openblas

Partial log (click to expand)
```
  /nix/store/qgilx8bpva0d3jg99g53kr9swhjady8y-gcc-7.3.0
  /nix/store/z1f5fla70bjgmfp9pnzqp72lbzhsn3vl-gcc-7.3.0-lib
copying path '/nix/store/z1f5fla70bjgmfp9pnzqp72lbzhsn3vl-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/h8ws6vmvyga884x0m5vfdqrzmqa7wrb1-isl-0.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8vmhlylgzm7074k0m0rpash0xy5c27wa-openblas-0.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qgilx8bpva0d3jg99g53kr9swhjady8y-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1py0m9bhz4jkszlffqbnksqdw1rf64d5-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/lzh9rcw3rjvbaj7n3z4nzsvcz85k2p2m-gcc-wrapper-7.3.0
/nix/store/1py0m9bhz4jkszlffqbnksqdw1rf64d5-gcc-wrapper-7.3.0
/nix/store/8vmhlylgzm7074k0m0rpash0xy5c27wa-openblas-0.3.1
```
