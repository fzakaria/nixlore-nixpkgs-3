From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [18.03] firefox-{esr,} 60
Date: Sat, 12 May 2018 11:25:53 +0000
Message-ID: <40396.c388548541@nixpkgs.nixlore.dev>
In-Reply-To: <40396@nixpkgs.nixlore.dev>
References: <40396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40396#issuecomment-388548541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40396&attempt_id=9fc6efb4-e58e-4e44-b9a0-1ba60a913419)

Attempted: nspr, nss, sqlite

Partial log (click to expand)
```
Generate a DSA key pair ...
Moving /nix/store/nx0s7s7pddny8x10j628a18p8jw9ccsa-nss-3.36.1/bin to /nix/store/swrax095kcf3f9kpj40x6v76yc2c6kll-nss-3.36.1-tools/bin
rmdir: failed to remove '/nix/store/nx0s7s7pddny8x10j628a18p8jw9ccsa-nss-3.36.1': Directory not empty
Moving /nix/store/swrax095kcf3f9kpj40x6v76yc2c6kll-nss-3.36.1-tools/bin/nss-config to /nix/store/j3xdj5kpw1v9fhds12imlypb8nw86cjz-nss-3.36.1-dev/bin/nss-config
rmdir: failed to remove '/nix/store/swrax095kcf3f9kpj40x6v76yc2c6kll-nss-3.36.1-tools/bin': Directory not empty
Moving /nix/store/nx0s7s7pddny8x10j628a18p8jw9ccsa-nss-3.36.1/lib/libcrmf.a to /nix/store/j3xdj5kpw1v9fhds12imlypb8nw86cjz-nss-3.36.1-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/nx0s7s7pddny8x10j628a18p8jw9ccsa-nss-3.36.1/lib': Directory not empty
/nix/store/lxv3zk13mvpsnq6kxq1qdckyj6p3airr-nspr-4.19
/nix/store/nx0s7s7pddny8x10j628a18p8jw9ccsa-nss-3.36.1
/nix/store/7wribi9yrwl5ngj3k9qc75a7phmbcns4-sqlite-3.22.0-bin
```
