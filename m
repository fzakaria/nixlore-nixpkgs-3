From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20181018 -> 0.0.20181119
Date: Tue, 20 Nov 2018 09:13:23 +0000
Message-ID: <50833.c440198792@nixpkgs.nixlore.dev>
In-Reply-To: <50833@nixpkgs.nixlore.dev>
References: <50833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50833#issuecomment-440198792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50833&attempt_id=2e047a77-4976-4ab9-be01-e4db8779b03e)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119
shrinking /nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119/bin/wg
gzipping man pages under /nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119/lib  /nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119/bin
patching script interpreter paths in /nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119
/nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119...
/nix/store/bzzlcf5bvmfx9m9mp8kzfq932p4zyr7d-wireguard-tools-0.0.20181119
```
