From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: fix pynacl dependency
Date: Mon, 19 Feb 2018 15:10:48 +0000
Message-ID: <35179.c366721068@nixpkgs.nixlore.dev>
In-Reply-To: <35179@nixpkgs.nixlore.dev>
References: <35179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35179#issuecomment-366721068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35179&attempt_id=89e33054-5230-4515-8f36-b2b728ef7576)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0/lib  /nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0/bin 
patching script interpreter paths in /nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0
checking for references to /tmp/nix-build-matrix-synapse-0.26.0.drv-0 in /nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0...
wrapping `/nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0/bin/homeserver'...
wrapping `/nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0/bin/synapse_port_db'...
wrapping `/nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0/bin/register_new_matrix_user'...
wrapping `/nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0/bin/synctl'...
wrapping `/nix/store/a242gkfdfj94bdyw6xjdn2qd5jz39k7v-matrix-synapse-0.26.0/bin/hash_password'...
```
