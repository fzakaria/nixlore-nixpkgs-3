From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 9.6.1 -> 9.7.1
Date: Tue, 06 Mar 2018 14:27:12 +0000
Message-ID: <36373.c370798050@nixpkgs.nixlore.dev>
In-Reply-To: <36373@nixpkgs.nixlore.dev>
References: <36373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36373#issuecomment-370798050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36373&attempt_id=28df0115-8d6a-4ae8-8772-69d23b427270)

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1
shrinking /nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1/bin/node
gzipping man pages under /nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1/lib  /nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1/bin
patching script interpreter paths in /nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1
checking for references to /build in /nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1...
/nix/store/65zs9pz750sd4ydjyg5cnci284x88ldq-nodejs-9.7.1
```
