From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.20 -> 0.4.23
Date: Wed, 02 May 2018 09:51:11 +0000
Message-ID: <39852.c385924643@nixpkgs.nixlore.dev>
In-Reply-To: <39852@nixpkgs.nixlore.dev>
References: <39852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39852#issuecomment-385924643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39852&attempt_id=2f6d25f8-90a6-4af9-a476-13db4abff895)

Attempted: solc

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh7mn70s4k2yrfphypsbj92r69avyrsm-solc-0.4.23/lib  /nix/store/kh7mn70s4k2yrfphypsbj92r69avyrsm-solc-0.4.23/bin
patching script interpreter paths in /nix/store/kh7mn70s4k2yrfphypsbj92r69avyrsm-solc-0.4.23
head: write error: Broken pipe
checking for references to /build in /nix/store/kh7mn70s4k2yrfphypsbj92r69avyrsm-solc-0.4.23...
shrinking RPATHs of ELF executables and libraries in /nix/store/v5dhh84qrv7svlzk8vdvmvisy8b0h7dm-solc-0.4.23-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v5dhh84qrv7svlzk8vdvmvisy8b0h7dm-solc-0.4.23-dev
checking for references to /build in /nix/store/v5dhh84qrv7svlzk8vdvmvisy8b0h7dm-solc-0.4.23-dev...
/nix/store/kh7mn70s4k2yrfphypsbj92r69avyrsm-solc-0.4.23
```
