From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.batteries: 2.8.0 -> 2.9.0
Date: Thu, 13 Sep 2018 05:48:06 +0000
Message-ID: <46532.c420891111@nixpkgs.nixlore.dev>
In-Reply-To: <46532@nixpkgs.nixlore.dev>
References: <46532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46532#issuecomment-420891111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46532&attempt_id=41e41dde-b668-436a-a31a-36cd02ba0797)

Attempted: fstar, satysfi

Partial log (click to expand)
```
install -m 644 lib-satysfi/dist/packages/* /nix/store/lwlnj4ls6gs4f898bpkp9jaqmq79pag3-satysfi-2018-03-07/share/satysfi/dist/packages
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwlnj4ls6gs4f898bpkp9jaqmq79pag3-satysfi-2018-03-07
shrinking /nix/store/lwlnj4ls6gs4f898bpkp9jaqmq79pag3-satysfi-2018-03-07/bin/satysfi
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwlnj4ls6gs4f898bpkp9jaqmq79pag3-satysfi-2018-03-07/bin
patching script interpreter paths in /nix/store/lwlnj4ls6gs4f898bpkp9jaqmq79pag3-satysfi-2018-03-07
checking for references to /build in /nix/store/lwlnj4ls6gs4f898bpkp9jaqmq79pag3-satysfi-2018-03-07...
/nix/store/zshwd541f4vgz72fxzn99q19lfixnzrz-fstar-0.9.6.0
/nix/store/lwlnj4ls6gs4f898bpkp9jaqmq79pag3-satysfi-2018-03-07
```
