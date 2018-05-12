From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [18.03] firefox-{esr,} 60
Date: Sat, 12 May 2018 08:39:24 +0000
Message-ID: <40396.c388540170@nixpkgs.nixlore.dev>
In-Reply-To: <40396@nixpkgs.nixlore.dev>
References: <40396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40396#issuecomment-388540170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40396&attempt_id=408ab06f-0b2f-465a-86f8-7e1e2729a1c1)

Attempted: nspr, nss

Partial log (click to expand)
```
    bb e1 3f eb d5 99 66 ab fa db
    4b d5 e9 70
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/3mbff5r06yj5kbgysr7j7fh17bwgyjxq-nss-3.36.1/bin to /nix/store/m6in1g7hvyqnzqy01c17326xmgbqciq5-nss-3.36.1-tools/bin
rmdir: failed to remove '/nix/store/3mbff5r06yj5kbgysr7j7fh17bwgyjxq-nss-3.36.1': Directory not empty
Moving /nix/store/m6in1g7hvyqnzqy01c17326xmgbqciq5-nss-3.36.1-tools/bin/nss-config to /nix/store/j3yjlkq894fby4wwf0zpjnicqx87isny-nss-3.36.1-dev/bin/nss-config
rmdir: failed to remove '/nix/store/m6in1g7hvyqnzqy01c17326xmgbqciq5-nss-3.36.1-tools/bin': Directory not empty
Moving /nix/store/3mbff5r06yj5kbgysr7j7fh17bwgyjxq-nss-3.36.1/lib/libcrmf.a to /nix/store/j3yjlkq894fby4wwf0zpjnicqx87isny-nss-3.36.1-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/3mbff5r06yj5kbgysr7j7fh17bwgyjxq-nss-3.36.1/lib': Directory not empty
```
