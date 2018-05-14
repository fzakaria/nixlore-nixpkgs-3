From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.375 -> 1.9.0.381
Date: Mon, 14 May 2018 10:19:22 +0000
Message-ID: <40477.c388768555@nixpkgs.nixlore.dev>
In-Reply-To: <40477@nixpkgs.nixlore.dev>
References: <40477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40477#issuecomment-388768555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40477&attempt_id=d67da88f-7327-4fce-bdcc-f7ac9f7e1c6c)

Attempted: clojure

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/62l0wds76azn6qgp8abj2345nl647kxq-clojure-1.9.0.381/bin
patching script interpreter paths in /nix/store/62l0wds76azn6qgp8abj2345nl647kxq-clojure-1.9.0.381
/nix/store/62l0wds76azn6qgp8abj2345nl647kxq-clojure-1.9.0.381/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/62l0wds76azn6qgp8abj2345nl647kxq-clojure-1.9.0.381/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7l4igkyfks2xhrm741a3spj3kdd20h4-clojure-1.9.0.381-prefix/libexec
patching script interpreter paths in /nix/store/c7l4igkyfks2xhrm741a3spj3kdd20h4-clojure-1.9.0.381-prefix
/nix/store/62l0wds76azn6qgp8abj2345nl647kxq-clojure-1.9.0.381
```
