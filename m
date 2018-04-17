From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: use jemalloc 4.5.0
Date: Tue, 17 Apr 2018 02:29:51 +0000
Message-ID: <38995.c381811343@nixpkgs.nixlore.dev>
In-Reply-To: <38995@nixpkgs.nixlore.dev>
References: <38995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38995#issuecomment-381811343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38995&attempt_id=28ec8208-6b4c-4246-8404-13424a3af726)

Attempted: jemalloc450, jemalloc

Partial log (click to expand)
```
these paths will be fetched (0.50 MiB download, 4.10 MiB unpacked):
  /nix/store/2jzs75jhq8590i1vwc89dks1hzfpac7i-jemalloc-4.5.0
  /nix/store/wiimy8pkpf9v57gvqaa1npqk17965pym-jemalloc-5.0.1
copying path '/nix/store/2jzs75jhq8590i1vwc89dks1hzfpac7i-jemalloc-4.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wiimy8pkpf9v57gvqaa1npqk17965pym-jemalloc-5.0.1' from 'https://cache.nixos.org'...
/nix/store/2jzs75jhq8590i1vwc89dks1hzfpac7i-jemalloc-4.5.0
/nix/store/wiimy8pkpf9v57gvqaa1npqk17965pym-jemalloc-5.0.1
```
