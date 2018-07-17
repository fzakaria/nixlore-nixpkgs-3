From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: 2.4.0 -> 2.5.0
Date: Tue, 17 Jul 2018 12:46:18 +0000
Message-ID: <43617.c405569245@nixpkgs.nixlore.dev>
In-Reply-To: <43617@nixpkgs.nixlore.dev>
References: <43617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43617#issuecomment-405569245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43617&attempt_id=fd2e2cd0-1268-42eb-b964-dc3d39429fa6)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mp7v01861lh983aa95jfryc5pqn5hsqa-hub-2.5.0-bin
shrinking /nix/store/mp7v01861lh983aa95jfryc5pqn5hsqa-hub-2.5.0-bin/bin/hub
gzipping man pages under /nix/store/mp7v01861lh983aa95jfryc5pqn5hsqa-hub-2.5.0-bin/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mp7v01861lh983aa95jfryc5pqn5hsqa-hub-2.5.0-bin/bin
patching script interpreter paths in /nix/store/mp7v01861lh983aa95jfryc5pqn5hsqa-hub-2.5.0-bin
checking for references to /build in /nix/store/mp7v01861lh983aa95jfryc5pqn5hsqa-hub-2.5.0-bin...
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
/nix/store/mp7v01861lh983aa95jfryc5pqn5hsqa-hub-2.5.0-bin
```
