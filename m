From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: 0.92.1 -> 0.93.1
Date: Tue, 07 Aug 2018 06:22:29 +0000
Message-ID: <44591.c410946815@nixpkgs.nixlore.dev>
In-Reply-To: <44591@nixpkgs.nixlore.dev>
References: <44591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44591#issuecomment-410946815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44591&attempt_id=4ad27e06-9c2f-4359-9b87-d6d8b7385138)

Attempted: quakespasm

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash install
cp quakespasm /nix/store/5dyv951q0liw9iizyjbxdk5bp6kr0nmj-quakespasm-0.93.1/bin/quake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5dyv951q0liw9iizyjbxdk5bp6kr0nmj-quakespasm-0.93.1
shrinking /nix/store/5dyv951q0liw9iizyjbxdk5bp6kr0nmj-quakespasm-0.93.1/bin/quake
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dyv951q0liw9iizyjbxdk5bp6kr0nmj-quakespasm-0.93.1/bin
patching script interpreter paths in /nix/store/5dyv951q0liw9iizyjbxdk5bp6kr0nmj-quakespasm-0.93.1
checking for references to /build in /nix/store/5dyv951q0liw9iizyjbxdk5bp6kr0nmj-quakespasm-0.93.1...
/nix/store/5dyv951q0liw9iizyjbxdk5bp6kr0nmj-quakespasm-0.93.1
```
