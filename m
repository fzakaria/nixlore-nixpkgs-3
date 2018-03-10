From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.dogecoin: use boost165
Date: Sat, 10 Mar 2018 02:44:58 +0000
Message-ID: <36718.c371996547@nixpkgs.nixlore.dev>
In-Reply-To: <36718@nixpkgs.nixlore.dev>
References: <36718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36718#issuecomment-371996547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36718&attempt_id=5fcd287f-be65-4a7d-a3f1-b942216ab547)

Partial log (click to expand)
```
     bool Erase(const K& key, bool fSync = false) throw(leveldb_error)
                                                  ^~~~~
./leveldbwrapper.h:152:63: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
     bool WriteBatch(CLevelDBBatch& batch, bool fSync = false) throw(leveldb_error);
                                                               ^~~~~
./leveldbwrapper.h:160:17: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
     bool Sync() throw(leveldb_error)
                 ^~~~~
building of '/nix/store/zbi6n6il06xd6s0b60lbnqswl9i2jrm0-dogecoin-1.10.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/zbi6n6il06xd6s0b60lbnqswl9i2jrm0-dogecoin-1.10.0.drv' failed
```
