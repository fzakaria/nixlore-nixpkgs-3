From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow: 0.80.0 -> 0.85.0
Date: Wed, 07 Nov 2018 08:15:06 +0000
Message-ID: <49822.c436540226@nixpkgs.nixlore.dev>
In-Reply-To: <49822@nixpkgs.nixlore.dev>
References: <49822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49822#issuecomment-436540226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49822&attempt_id=00d68bf5-b38b-48b7-8192-1b8dd7c5c9cb)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05slxgxzwh5ljy09k0ggiq03pgsbx07a-flow-0.85.0
shrinking /nix/store/05slxgxzwh5ljy09k0ggiq03pgsbx07a-flow-0.85.0/bin/flow
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/05slxgxzwh5ljy09k0ggiq03pgsbx07a-flow-0.85.0/bin
patching script interpreter paths in /nix/store/05slxgxzwh5ljy09k0ggiq03pgsbx07a-flow-0.85.0
checking for references to /build in /nix/store/05slxgxzwh5ljy09k0ggiq03pgsbx07a-flow-0.85.0...
/nix/store/05slxgxzwh5ljy09k0ggiq03pgsbx07a-flow-0.85.0
```
