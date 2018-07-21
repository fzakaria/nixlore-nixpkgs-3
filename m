From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dejagnu: 1.6 -> 1.6.1
Date: Sat, 21 Jul 2018 08:50:46 +0000
Message-ID: <43876.c406781709@nixpkgs.nixlore.dev>
In-Reply-To: <43876@nixpkgs.nixlore.dev>
References: <43876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43876#issuecomment-406781709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43876&attempt_id=486b3fa5-49ac-460f-bb1c-b3a60c18e82f)

Attempted: dejagnu

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1
gzipping man pages under /nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1/bin
patching script interpreter paths in /nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1
/nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1/share/dejagnu/libexec/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1/bin/.runtest-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1...
/nix/store/8s01vj9m959bqs5fp7zs9if19lg7k9km-dejagnu-1.6.1
```
