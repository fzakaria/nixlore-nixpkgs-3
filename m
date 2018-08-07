From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cassandra version bumps
Date: Tue, 07 Aug 2018 16:20:55 +0000
Message-ID: <44615.c411116034@nixpkgs.nixlore.dev>
In-Reply-To: <44615@nixpkgs.nixlore.dev>
References: <44615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44615#issuecomment-411116034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44615&attempt_id=18fd6bad-50a9-4879-83aa-e9501ee927cc)

Attempted: cassandra_3_0, cassandra_3_11, cassandra_2_1, cassandra_2_2

Partial log (click to expand)
```
/nix/store/wr32wd274ry0s8i8gpbx4kf7nlid9lj4-cassandra-3.11.3/bin/.nodetool-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/wr32wd274ry0s8i8gpbx4kf7nlid9lj4-cassandra-3.11.3/bin/.cqlsh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/wr32wd274ry0s8i8gpbx4kf7nlid9lj4-cassandra-3.11.3/bin/.sstableupgrade-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/wr32wd274ry0s8i8gpbx4kf7nlid9lj4-cassandra-3.11.3/bin/debug-cql: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/wr32wd274ry0s8i8gpbx4kf7nlid9lj4-cassandra-3.11.3/bin/.sstableloader-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/wr32wd274ry0s8i8gpbx4kf7nlid9lj4-cassandra-3.11.3/bin/sstableutil: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/lmx1yxxij7jy4kvphr10s55r9pkrqw6j-cassandra-3.0.17
/nix/store/wr32wd274ry0s8i8gpbx4kf7nlid9lj4-cassandra-3.11.3
/nix/store/rdhdgyvfqypsgf4ip7hnafn0y52r0sm3-cassandra-2.1.20
/nix/store/m3h5w3wq3zjrjsnlm28q453m1fybilii-cassandra-2.2.13
```
