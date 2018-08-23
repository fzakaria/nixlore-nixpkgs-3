From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.piqi{,-ocaml}: fix build with OCaml 4.06
Date: Thu, 23 Aug 2018 20:50:20 +0000
Message-ID: <45481.c415566613@nixpkgs.nixlore.dev>
In-Reply-To: <45481@nixpkgs.nixlore.dev>
References: <45481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45481#issuecomment-415566613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45481&attempt_id=de0b560e-a17a-417c-a2e3-62efe555a6ad)

Attempted: ocamlPackages.piqi, ocamlPackages.piqi-ocaml

Partial log (click to expand)
```
shrinking /nix/store/lyl3llr8jfzm0mrjlwhd64jz8crdq9hc-piqi-ocaml-0.7.5/lib/ocaml/4.06.1/site-lib/piqirun/piqirun_ext.o
wrong ELF type
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/lyl3llr8jfzm0mrjlwhd64jz8crdq9hc-piqi-ocaml-0.7.5/lib  /nix/store/lyl3llr8jfzm0mrjlwhd64jz8crdq9hc-piqi-ocaml-0.7.5/bin
patching script interpreter paths in /nix/store/lyl3llr8jfzm0mrjlwhd64jz8crdq9hc-piqi-ocaml-0.7.5
checking for references to /build in /nix/store/lyl3llr8jfzm0mrjlwhd64jz8crdq9hc-piqi-ocaml-0.7.5...
wrong ELF type
wrong ELF type
/nix/store/k135ihf4ddpqsxwkiddn49lakbapynis-piqi-0.6.13
/nix/store/lyl3llr8jfzm0mrjlwhd64jz8crdq9hc-piqi-ocaml-0.7.5
```
