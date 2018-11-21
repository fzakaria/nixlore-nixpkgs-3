From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kythe: Add missing executable, fix rpath and symlink executables into bin
Date: Wed, 21 Nov 2018 14:32:44 +0000
Message-ID: <50882.c440682043@nixpkgs.nixlore.dev>
In-Reply-To: <50882@nixpkgs.nixlore.dev>
References: <50882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50882#issuecomment-440682043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50882&attempt_id=8c7e306d-5f22-4a5d-8830-26ae22c0ac4d)

Attempted: kythe

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hr5360hqkh0hcz25igpp4pjibqc1ji3w-kythe-0.0.28/bin
patching script interpreter paths in /nix/store/hr5360hqkh0hcz25igpp4pjibqc1ji3w-kythe-0.0.28
/nix/store/hr5360hqkh0hcz25igpp4pjibqc1ji3w-kythe-0.0.28/extractors/javac-wrapper.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hr5360hqkh0hcz25igpp4pjibqc1ji3w-kythe-0.0.28...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/hr5360hqkh0hcz25igpp4pjibqc1ji3w-kythe-0.0.28
```
