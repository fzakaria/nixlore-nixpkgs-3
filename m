From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altcoins.bitcoin-unlimited: 1.0.2.0 - > 1.0.3.0
Date: Sat, 10 Mar 2018 02:29:14 +0000
Message-ID: <36715.c371995472@nixpkgs.nixlore.dev>
In-Reply-To: <36715@nixpkgs.nixlore.dev>
References: <36715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36715#issuecomment-371995472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36715&attempt_id=07d140f5-4966-4bf4-a0e4-c7a0aa3e7a7b)

Partial log (click to expand)
```
     bool Erase(const K& key, bool fSync = false) throw(dbwrapper_error)
                                                  ^~~~~
./dbwrapper.h:244:58: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
     bool WriteBatch(CDBBatch& batch, bool fSync = false) throw(dbwrapper_error);
                                                          ^~~~~
./dbwrapper.h:252:17: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
     bool Sync() throw(dbwrapper_error)
                 ^~~~~
building of '/nix/store/ngg04r6671r4z6w954j322k0mg3hqw59-bitcoin-unlimited-1.0.3.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/ngg04r6671r4z6w954j322k0mg3hqw59-bitcoin-unlimited-1.0.3.0.drv' failed
```
