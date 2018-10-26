From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Fri, 26 Oct 2018 21:18:45 +0000
Message-ID: <47967.c433546428@nixpkgs.nixlore.dev>
In-Reply-To: <47967@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#issuecomment-433546428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47967&attempt_id=f7478423-64c9-4868-9876-1cd60f80d576)

Attempted: kind

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1bhjygmb1xs24n2yx6fl6b4dz4zg8dsg-kind-2018-10-03-2ae73f8-bin
shrinking /nix/store/1bhjygmb1xs24n2yx6fl6b4dz4zg8dsg-kind-2018-10-03-2ae73f8-bin/bin/kind
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bhjygmb1xs24n2yx6fl6b4dz4zg8dsg-kind-2018-10-03-2ae73f8-bin/bin
patching script interpreter paths in /nix/store/1bhjygmb1xs24n2yx6fl6b4dz4zg8dsg-kind-2018-10-03-2ae73f8-bin
checking for references to /build in /nix/store/1bhjygmb1xs24n2yx6fl6b4dz4zg8dsg-kind-2018-10-03-2ae73f8-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/1bhjygmb1xs24n2yx6fl6b4dz4zg8dsg-kind-2018-10-03-2ae73f8-bin
```
