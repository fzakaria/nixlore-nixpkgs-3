From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.37.0 -> 0.40.0
Date: Thu, 06 Sep 2018 08:10:21 +0000
Message-ID: <46137.c419004938@nixpkgs.nixlore.dev>
In-Reply-To: <46137@nixpkgs.nixlore.dev>
References: <46137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46137#issuecomment-419004938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46137&attempt_id=d2188c1c-fea6-451e-a205-9a41d6b8910d)

Attempted: rust-bindgen

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w46l5j4wfpqp9x17ri69wk1dqpc2pqjx-rust-bindgen-0.40.0
shrinking /nix/store/w46l5j4wfpqp9x17ri69wk1dqpc2pqjx-rust-bindgen-0.40.0/bin/.bindgen-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w46l5j4wfpqp9x17ri69wk1dqpc2pqjx-rust-bindgen-0.40.0/bin
patching script interpreter paths in /nix/store/w46l5j4wfpqp9x17ri69wk1dqpc2pqjx-rust-bindgen-0.40.0
/nix/store/w46l5j4wfpqp9x17ri69wk1dqpc2pqjx-rust-bindgen-0.40.0/bin/bindgen: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/w46l5j4wfpqp9x17ri69wk1dqpc2pqjx-rust-bindgen-0.40.0...
/nix/store/w46l5j4wfpqp9x17ri69wk1dqpc2pqjx-rust-bindgen-0.40.0
```
