From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.2.4 -> 6.3.6
Date: Sat, 26 Oct 2019 01:35:05 +0000
Message-ID: <71871.r307504190@nixpkgs.nixlore.dev>
In-Reply-To: <71871@nixpkgs.nixlore.dev>
References: <71871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71871#pullrequestreview-307504190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (4 broken on master)
diff LGTM

```
[9 built (1 failed), 62 copied (787.6 MiB), 186.6 MiB DL]
error: build of '/nix/store/fnczlqcikxlhfsihl5f4cq7230dc0175-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71871
2 package are marked as broken and were skipped:
bareos osquery

4 package failed to build:
ceph ceph-client libceph sambaFull

8 package were build:
blockbook haskellPackages.corenlp-parser haskellPackages.rocksdb-haskell haskellPackages.rocksdb-query rocksdb rocksdb_lite sortmerna zeek
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
