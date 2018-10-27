From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.35 -> 0.7.0
Date: Sat, 27 Oct 2018 13:24:38 +0000
Message-ID: <49259.c433619980@nixpkgs.nixlore.dev>
In-Reply-To: <49259@nixpkgs.nixlore.dev>
References: <49259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49259#issuecomment-433619980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49259&attempt_id=f5faed34-190d-4288-859e-79465e241da7)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/bin/dumpsolv
shrinking /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/lib64/libsolvext.so.1
shrinking /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/lib64/libsolv.so.1
gzipping man pages under /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/lib64  /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/bin
patching script interpreter paths in /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0
checking for references to /build in /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0...
moving /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/lib64/* to /nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0/lib
/nix/store/4jqhjfg9rgc16yka3ahn1pcsjgmcyjiy-libsolv-0.7.0
```
