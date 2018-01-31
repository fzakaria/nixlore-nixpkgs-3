From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 1.9.8 -> 2.1.0
Date: Wed, 31 Jan 2018 15:14:01 +0000
Message-ID: <34453.r92958113@nixpkgs.nixlore.dev>
In-Reply-To: <34453@nixpkgs.nixlore.dev>
References: <34453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34453#pullrequestreview-92958113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34453)

Partial log (click to expand)
```
Created /nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0/lib/pkgconfig/DafnyPipeline.pc
Created /nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0/lib/pkgconfig/DafnyRuntime.pc
Created /nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0/lib/pkgconfig/System.Collections.Immutable.pc
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0
patching script interpreter paths in /nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0
/nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0/lib/dotnet/Dafny/dafny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0/lib/dotnet/Dafny/dafny-server: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-Dafny-2.1.0.drv-0 in /nix/store/irk0nllv87hzs3j1ri1579ycnai32il1-Dafny-2.1.0...
```
