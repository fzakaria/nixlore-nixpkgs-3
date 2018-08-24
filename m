From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 5.1.0 -> 5.2.0
Date: Fri, 24 Aug 2018 06:53:56 +0000
Message-ID: <45550.c415669170@nixpkgs.nixlore.dev>
In-Reply-To: <45550@nixpkgs.nixlore.dev>
References: <45550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45550#issuecomment-415669170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45550&attempt_id=804ec260-2b71-48cd-b2c5-70df5ac7e5f8)

Attempted: openvdb

Partial log (click to expand)
```
    popd > /dev/null
Copied libopenvdb to /nix/store/2g6sz8w7psqdd02q2bajrf56ncf1g2rr-openvdb-5.2.0/lib
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2g6sz8w7psqdd02q2bajrf56ncf1g2rr-openvdb-5.2.0
shrinking /nix/store/2g6sz8w7psqdd02q2bajrf56ncf1g2rr-openvdb-5.2.0/lib/libopenvdb.so.5.2.0
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/2g6sz8w7psqdd02q2bajrf56ncf1g2rr-openvdb-5.2.0/lib
patching script interpreter paths in /nix/store/2g6sz8w7psqdd02q2bajrf56ncf1g2rr-openvdb-5.2.0
checking for references to /build in /nix/store/2g6sz8w7psqdd02q2bajrf56ncf1g2rr-openvdb-5.2.0...
/nix/store/2g6sz8w7psqdd02q2bajrf56ncf1g2rr-openvdb-5.2.0
```
