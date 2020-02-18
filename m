From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: 1.1.0 -> 1.6.1
Date: Tue, 18 Feb 2020 07:49:46 +0000
Message-ID: <80403.c587325930@nixpkgs.nixlore.dev>
In-Reply-To: <80403@nixpkgs.nixlore.dev>
References: <80403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80403#issuecomment-587325930
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure:
```
/nix/store/h7i49dl44vcsb0mls05xmwjfyzj42p3z-mimalloc-1.6.1/lib/mimalloc-1.6/libmimalloc.1.6.dylib
/nix/store/h7i49dl44vcsb0mls05xmwjfyzj42p3z-mimalloc-1.6.1/lib/mimalloc-1.6/libmimalloc.a
/nix/store/h7i49dl44vcsb0mls05xmwjfyzj42p3z-mimalloc-1.6.1/lib/mimalloc-1.6/libmimalloc.dylib
/nix/store/h7i49dl44vcsb0mls05xmwjfyzj42p3z-mimalloc-1.6.1/lib/mimalloc-1.6/mimalloc.o
mv: cannot stat '/nix/store/h7i49dl44vcsb0mls05xmwjfyzj42p3z-mimalloc-1.6.1/lib/mimalloc-1.6/libmimalloc.dylib.1.6': No such file or directory
```
