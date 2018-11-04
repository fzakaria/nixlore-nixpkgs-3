From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: fix darwin build
Date: Sun, 04 Nov 2018 11:52:44 +0000
Message-ID: <49708.c435663234@nixpkgs.nixlore.dev>
In-Reply-To: <49708@nixpkgs.nixlore.dev>
References: <49708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49708#issuecomment-435663234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49708&attempt_id=b9c1f36e-3c57-4b31-81a1-117b7bf200fa)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2
shrinking /nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2/bin/nix-index
shrinking /nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2/bin/nix-locate
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2
/nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2...
/nix/store/igvrkk5qvxwmjbq1nggmlq988y5cd9v7-nix-index-0.1.2
```
