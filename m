From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gremlin-console: init at 3.3.3
Date: Sat, 29 Sep 2018 07:52:08 +0000
Message-ID: <47511.c425625144@nixpkgs.nixlore.dev>
In-Reply-To: <47511@nixpkgs.nixlore.dev>
References: <47511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47511#issuecomment-425625144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47511&attempt_id=e4fc27d0-cb4c-4861-9276-0089b3cfb7e4)

Attempted: gremlin-console

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/njzr4v2slr9a23cf2990p939k9q5x21m-gremlin-console-3.3.3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/njzr4v2slr9a23cf2990p939k9q5x21m-gremlin-console-3.3.3/bin
patching script interpreter paths in /nix/store/njzr4v2slr9a23cf2990p939k9q5x21m-gremlin-console-3.3.3
/nix/store/njzr4v2slr9a23cf2990p939k9q5x21m-gremlin-console-3.3.3/opt/bin/gremlin-console: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/njzr4v2slr9a23cf2990p939k9q5x21m-gremlin-console-3.3.3...
/nix/store/njzr4v2slr9a23cf2990p939k9q5x21m-gremlin-console-3.3.3
```
