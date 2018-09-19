From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Wed, 19 Sep 2018 22:17:09 +0000
Message-ID: <45708.c422977230@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-422977230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=27e1d39f-d439-43ff-a44d-f80f87cd4bf9)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1xri3y7m88v0wfw4v3yz22m859ai71p4-boehm-gc-7.6.8-dev
patching script interpreter paths in /nix/store/1xri3y7m88v0wfw4v3yz22m859ai71p4-boehm-gc-7.6.8-dev
checking for references to /build in /nix/store/1xri3y7m88v0wfw4v3yz22m859ai71p4-boehm-gc-7.6.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ssa9b7lbf65y78gsfnrnqn9g4s45w2ib-boehm-gc-7.6.8-doc
patching script interpreter paths in /nix/store/ssa9b7lbf65y78gsfnrnqn9g4s45w2ib-boehm-gc-7.6.8-doc
checking for references to /build in /nix/store/ssa9b7lbf65y78gsfnrnqn9g4s45w2ib-boehm-gc-7.6.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/5xbxmdl6wldqpwh3rxwfw0lh9i0yj4g9-boehm-gc-7.6.8-debug
patching script interpreter paths in /nix/store/5xbxmdl6wldqpwh3rxwfw0lh9i0yj4g9-boehm-gc-7.6.8-debug
checking for references to /build in /nix/store/5xbxmdl6wldqpwh3rxwfw0lh9i0yj4g9-boehm-gc-7.6.8-debug...
/nix/store/8la9zmn599nsgdc40wy8svis4hr2qif4-boehm-gc-7.6.8
```
