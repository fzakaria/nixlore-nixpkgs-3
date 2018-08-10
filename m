From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 15:59:24 +0000
Message-ID: <44875.c412127416@nixpkgs.nixlore.dev>
In-Reply-To: <44875@nixpkgs.nixlore.dev>
References: <44875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875#issuecomment-412127416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44875&attempt_id=39cff756-922e-4695-b717-c07aed601774)

Attempted: gdbm

Partial log (click to expand)
```
these paths will be fetched (6.11 MiB download, 24.46 MiB unpacked):
  /nix/store/rvmrk2ziwvz1rawkx4czriq6v8v1m8g4-glibc-2.27
  /nix/store/zd24kjkx4gji3zj543r7fjxisz2ddfq9-gdbm-1.17
copying path '/nix/store/rvmrk2ziwvz1rawkx4czriq6v8v1m8g4-glibc-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/zd24kjkx4gji3zj543r7fjxisz2ddfq9-gdbm-1.17' from 'https://cache.nixos.org'...
/nix/store/zd24kjkx4gji3zj543r7fjxisz2ddfq9-gdbm-1.17
```
