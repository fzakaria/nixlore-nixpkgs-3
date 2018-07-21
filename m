From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 0.88.3 -> 1.0.0
Date: Sat, 21 Jul 2018 23:03:05 +0000
Message-ID: <43819.c406828848@nixpkgs.nixlore.dev>
In-Reply-To: <43819@nixpkgs.nixlore.dev>
References: <43819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43819#issuecomment-406828848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43819&attempt_id=5ed3ca14-2c81-44e7-8f37-684df0b48a2c)

Attempted: why3

Partial log (click to expand)
```
        lib/why3/META /nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0/lib/ocaml/4.05.0/site-lib//why3
/nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/mkdir -p /nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0/lib/ocaml/4.05.0/site-lib//why3
/nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 lib/why3/why3extract.a lib/why3/why3extract.cmx lib/why3/why3extract.cmi lib/why3/why3extract.cmxa lib/why3/why3extract.cmxs \
  /nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0/lib/ocaml/4.05.0/site-lib//why3
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0/lib  /nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0/bin
patching script interpreter paths in /nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0
/nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0/lib/why3/why3-call-pvs: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/85ldjylddm7y18a3pfpf80b4sqb55jaa-why3-1.0.0
```
