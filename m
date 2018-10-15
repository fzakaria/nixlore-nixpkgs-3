From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Mon, 15 Oct 2018 19:44:47 +0000
Message-ID: <46667.c429987769@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-429987769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46667&attempt_id=bb1e2ac4-00f7-4529-adba-489e05401876)

Attempted: python36Packages.hoomd-blue

Partial log (click to expand)
```
shrinking /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4/lib/python3.6/site-packages/hoomd/libquickhull.so
shrinking /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4/lib/python3.6/site-packages/hoomd/metal/_metal.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4/lib/python3.6/site-packages/hoomd/_hoomd.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4/lib/python3.6/site-packages/hoomd/hpmc/_hpmc.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4/lib/python3.6/site-packages/hoomd/deprecated/_deprecated.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4/lib/python3.6/site-packages/hoomd/example_plugin/_example_plugin.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4/lib
patching script interpreter paths in /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4
checking for references to /build in /nix/store/8ygidmr77xmbyzq8q8b00kmva1nf2n74-hoomd-blue-2.3.4...
```
