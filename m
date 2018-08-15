From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atd: 1.12.0 -> 2.0.0
Date: Wed, 15 Aug 2018 08:29:00 +0000
Message-ID: <45046.c413129843@nixpkgs.nixlore.dev>
In-Reply-To: <45046@nixpkgs.nixlore.dev>
References: <45046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45046#issuecomment-413129843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45046&attempt_id=006eb389-2238-4091-966e-6980ff8aeea8)

Attempted: ocamlPackages.atd

Partial log (click to expand)
```
Processing file atdj.install as atdj.
Processing file atdgen-runtime.install as atdgen-runtime.
post-installation fixup
moving /nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0/doc to /nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0/share/doc
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0/lib  /nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0/bin
patching script interpreter paths in /nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0
/nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0/bin/atdgen-cppo: interpreter directive changed from " /bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0/bin/cppo-json: interpreter directive changed from " /bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/c7ddhgqjxqbafw87xij0k022wdj43c8m-ocaml4.05.0-atd-2.0.0
```
