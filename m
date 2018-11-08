From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Thu, 08 Nov 2018 19:24:09 +0000
Message-ID: <49921.c437124251@nixpkgs.nixlore.dev>
In-Reply-To: <49921@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#issuecomment-437124251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49921&attempt_id=9e4edd42-df50-4762-8e7c-b5b845395ae5)

Attempted: ocamlPackages_latest.zmq

Partial log (click to expand)
```
      ocamlc zmq/src/poll.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
installing
Processing file zmq.install as zmq.
post-installation fixup
moving /nix/store/ldkphdh33iglp0hnbda0h3mhc821g7s9-ocaml4.07.1-zmq-20180726/doc to /nix/store/ldkphdh33iglp0hnbda0h3mhc821g7s9-ocaml4.07.1-zmq-20180726/share/doc
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ldkphdh33iglp0hnbda0h3mhc821g7s9-ocaml4.07.1-zmq-20180726/lib
patching script interpreter paths in /nix/store/ldkphdh33iglp0hnbda0h3mhc821g7s9-ocaml4.07.1-zmq-20180726
/nix/store/ldkphdh33iglp0hnbda0h3mhc821g7s9-ocaml4.07.1-zmq-20180726
```
