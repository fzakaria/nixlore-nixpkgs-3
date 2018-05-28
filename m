From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Mon, 28 May 2018 19:52:15 +0000
Message-ID: <40611.c392594042@nixpkgs.nixlore.dev>
In-Reply-To: <40611@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#issuecomment-392594042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40611&attempt_id=c938a2fb-63cb-4df8-9436-0e9f5bd07b9d)

Attempted: urn

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash -B
lua bin/urn.lua urn/cli.lisp -o bin/urn.lua -O2 --plugin plugins/fold-defgeneric.lisp --plugin plugins/fold-bool.lisp --shebang --chmod
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2scihjw6c4lazr70lllnwczsplhff2bd-urn-0.7.1/lib  /nix/store/2scihjw6c4lazr70lllnwczsplhff2bd-urn-0.7.1/bin
patching script interpreter paths in /nix/store/2scihjw6c4lazr70lllnwczsplhff2bd-urn-0.7.1
/nix/store/2scihjw6c4lazr70lllnwczsplhff2bd-urn-0.7.1/bin/.urn-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/x0ayp4p0cxwvilcq1392v9z3j8dsy63c-urn-rt-0.7.1/bin/lua"
/nix/store/2scihjw6c4lazr70lllnwczsplhff2bd-urn-0.7.1
```
