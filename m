From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: use jemalloc 4.5.0
Date: Tue, 17 Apr 2018 02:27:21 +0000
Message-ID: <38995.c381810805@nixpkgs.nixlore.dev>
In-Reply-To: <38995@nixpkgs.nixlore.dev>
References: <38995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38995#issuecomment-381810805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38995&attempt_id=7336846f-2314-49dd-82dc-9acf7d41069b)

Attempted: jemalloc450, jemalloc, rocksdb

Partial log (click to expand)
```
these paths will be fetched (0.27 MiB download, 2.29 MiB unpacked):
  /nix/store/wiimy8pkpf9v57gvqaa1npqk17965pym-jemalloc-5.0.1
copying path '/nix/store/wiimy8pkpf9v57gvqaa1npqk17965pym-jemalloc-5.0.1' from 'https://cache.nixos.org'...
/nix/store/2jzs75jhq8590i1vwc89dks1hzfpac7i-jemalloc-4.5.0
/nix/store/wiimy8pkpf9v57gvqaa1npqk17965pym-jemalloc-5.0.1
/nix/store/rvzj3hx27zvg6lv12l3d2wrnjsibdw9g-rocksdb-5.10.3-dev
```
