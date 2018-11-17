From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procdump: init at 1.0.1
Date: Sat, 17 Nov 2018 15:24:49 +0000
Message-ID: <50435.c439625047@nixpkgs.nixlore.dev>
In-Reply-To: <50435@nixpkgs.nixlore.dev>
References: <50435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50435#issuecomment-439625047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50435&attempt_id=7fcc460f-a293-40b4-9112-b3db4d6810e9)

Attempted: procdump

Partial log (click to expand)
```
cp procdump.1 /nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1
shrinking /nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1/bin/procdump
gzipping man pages under /nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1/bin
patching script interpreter paths in /nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1
checking for references to /build in /nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1...
/nix/store/mlhhiw7d3h0dl1rrb41lrbwmfhidl4va-procdump-1.0.1
```
