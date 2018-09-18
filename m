From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Tue, 18 Sep 2018 17:11:18 +0000
Message-ID: <46299.c422474065@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-422474065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=e2f73999-a2a1-4393-a5fb-0f68f9615107)

Attempted: rr, clickhouse

The following builds were skipped because they don't evaluate on x86_64-linux: python27Packages.pycapnp

Partial log (click to expand)
```
[395/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/MergedBlockOutputStream.cpp.o
[396/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/ReplicatedMergeTreeAddress.cpp.o
[397/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/ReplicatedMergeTreeAlterThread.cpp.o
[398/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/ReplicatedMergeTreeBlockOutputStream.cpp.o
[399/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/ReplicatedMergeTreeCleanupThread.cpp.o
[400/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/ReplicatedMergeTreeLogEntry.cpp.o
[401/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/ReplicatedMergeTreeMutationEntry.cpp.o
[402/856] Building CXX object dbms/CMakeFiles/dbms.dir/src/Storages/MergeTree/ReplicatedMergeTreePartCheckThread.cpp.o
building of '/nix/store/vrny9qxqk1vydggicz99gbdp5031dps3-clickhouse-18.10.3.drv' timed out after 3600 seconds
error: build of '/nix/store/3jsl0xggpb9lkh3jdly62fhssm37da5w-rr-5.2.0.drv', '/nix/store/vrny9qxqk1vydggicz99gbdp5031dps3-clickhouse-18.10.3.drv' failed
```
