From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Fri, 27 Jul 2018 20:11:11 +0000
Message-ID: <41908.c408526603@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-408526603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=80d4f338-5f49-4188-910b-88fc341fa7a8)

Attempted: skopeo

Partial log (click to expand)
```
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7wq0ig6n8f4gwqplc8c3gvbggk0zw9h-skopeo-0.1.30-bin/bin
patching script interpreter paths in /nix/store/j7wq0ig6n8f4gwqplc8c3gvbggk0zw9h-skopeo-0.1.30-bin
checking for references to /build in /nix/store/j7wq0ig6n8f4gwqplc8c3gvbggk0zw9h-skopeo-0.1.30-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/a66iazbfq6z9nc1k9bpmyhxks7fwv5c9-skopeo-0.1.30-man
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a66iazbfq6z9nc1k9bpmyhxks7fwv5c9-skopeo-0.1.30-man
checking for references to /build in /nix/store/a66iazbfq6z9nc1k9bpmyhxks7fwv5c9-skopeo-0.1.30-man...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/j7wq0ig6n8f4gwqplc8c3gvbggk0zw9h-skopeo-0.1.30-bin
```
