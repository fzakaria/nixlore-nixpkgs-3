From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Sat, 26 May 2018 14:33:54 +0000
Message-ID: <40611.c392265345@nixpkgs.nixlore.dev>
In-Reply-To: <40611@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#issuecomment-392265345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40611&attempt_id=e28e1453-23aa-4c30-8d0c-26d453b87cb7)

Attempted: urn

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -B
lua bin/urn.lua urn/cli.lisp -o bin/urn.lua -O2 --plugin plugins/fold-defgeneric.lisp --plugin plugins/fold-bool.lisp --shebang --chmod
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nac4mcnyx2hrshj469npmq7q7d8q23n5-urn-0.7.1/lib  /nix/store/nac4mcnyx2hrshj469npmq7q7d8q23n5-urn-0.7.1/bin
patching script interpreter paths in /nix/store/nac4mcnyx2hrshj469npmq7q7d8q23n5-urn-0.7.1
/nix/store/nac4mcnyx2hrshj469npmq7q7d8q23n5-urn-0.7.1/bin/.urn-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/j2mq8qdl7vrk3gywjn8n2ixa2lvmcwi9-urn-rt-0.7.1/bin/lua"
/nix/store/nac4mcnyx2hrshj469npmq7q7d8q23n5-urn-0.7.1
```
