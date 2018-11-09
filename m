From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.2.0.0 -> 9.2.1.0
Date: Fri, 09 Nov 2018 22:15:09 +0000
Message-ID: <50076.c437511736@nixpkgs.nixlore.dev>
In-Reply-To: <50076@nixpkgs.nixlore.dev>
References: <50076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50076#issuecomment-437511736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50076&attempt_id=30793687-7c84-431d-b082-f38c5b9ace25)

Attempted: jruby

Partial log (click to expand)
```
mkdir: created directory '/nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0/lib/jruby/gems'
mkdir: created directory '/nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0/lib/jruby/gems/2.3.0'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0/lib  /nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0/bin
patching script interpreter paths in /nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0
/nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/nmpbhn75avrkxgpj18jy5b8kwqa4hx4a-jruby-9.2.1.0
```
