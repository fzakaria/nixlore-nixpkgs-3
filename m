From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.0 -> 0.5.1
Date: Wed, 23 May 2018 03:29:46 +0000
Message-ID: <40957.c391209121@nixpkgs.nixlore.dev>
In-Reply-To: <40957@nixpkgs.nixlore.dev>
References: <40957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40957#issuecomment-391209121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40957&attempt_id=9930b7ef-2c7c-49ca-9917-37c817d7d503)

Attempted: qjackctl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/irq1zg9pb6bis5i1j32hagpabz4jwj5b-qjackctl-0.5.1
shrinking /nix/store/irq1zg9pb6bis5i1j32hagpabz4jwj5b-qjackctl-0.5.1/bin/qjackctl
gzipping man pages under /nix/store/irq1zg9pb6bis5i1j32hagpabz4jwj5b-qjackctl-0.5.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/irq1zg9pb6bis5i1j32hagpabz4jwj5b-qjackctl-0.5.1/bin
patching script interpreter paths in /nix/store/irq1zg9pb6bis5i1j32hagpabz4jwj5b-qjackctl-0.5.1
checking for references to /build in /nix/store/irq1zg9pb6bis5i1j32hagpabz4jwj5b-qjackctl-0.5.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/irq1zg9pb6bis5i1j32hagpabz4jwj5b-qjackctl-0.5.1
```
