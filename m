From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.0.1 -> 5.1.0
Date: Tue, 30 Oct 2018 22:35:01 +0000
Message-ID: <49374.c434494582@nixpkgs.nixlore.dev>
In-Reply-To: <49374@nixpkgs.nixlore.dev>
References: <49374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49374#issuecomment-434494582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49374&attempt_id=44e4f411-bbe6-4d70-82c5-f446bf8489de)

Attempted: neovim, mariadb

The following builds were skipped because they don't evaluate on x86_64-darwin: rsyslog

Partial log (click to expand)
```
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmariadb.3.dylib: fixing dylib
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmysqld.19.dylib: fixing dylib
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmariadb.3.dylib: fixing dylib
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmysqld.19.dylib: fixing dylib
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmariadb.3.dylib: fixing dylib
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmysqld.19.dylib: fixing dylib
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmariadb.3.dylib: fixing dylib
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17/lib/libmysqld.19.dylib: fixing dylib
/nix/store/c4x0bya7ralwyvvb0f23gndrfdnigc3f-neovim-0.3.1
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17
```
