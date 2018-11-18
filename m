From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask-cors: 3.0.6 -> 3.0.7
Date: Sun, 18 Nov 2018 23:55:28 +0000
Message-ID: <50632.c439737842@nixpkgs.nixlore.dev>
In-Reply-To: <50632@nixpkgs.nixlore.dev>
References: <50632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50632#issuecomment-439737842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50632&attempt_id=4423c08c-e330-4eb9-a4c2-b5b4089f7b7c)

Attempted: python36Packages.alerta-server

The following builds were skipped because they don't evaluate on aarch64-linux: python36Packages.blaze

Partial log (click to expand)
```
Successfully installed alerta-server-6.3.2
/build/alerta-server-6.3.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5vrsqlx5fnjdnlwxlf1y3jws9h89a3mx-python3.6-alerta-server-6.3.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vrsqlx5fnjdnlwxlf1y3jws9h89a3mx-python3.6-alerta-server-6.3.2/lib  /nix/store/5vrsqlx5fnjdnlwxlf1y3jws9h89a3mx-python3.6-alerta-server-6.3.2/bin
patching script interpreter paths in /nix/store/5vrsqlx5fnjdnlwxlf1y3jws9h89a3mx-python3.6-alerta-server-6.3.2
checking for references to /build in /nix/store/5vrsqlx5fnjdnlwxlf1y3jws9h89a3mx-python3.6-alerta-server-6.3.2...
wrapping `/nix/store/5vrsqlx5fnjdnlwxlf1y3jws9h89a3mx-python3.6-alerta-server-6.3.2/bin/.alertad-wrapped'...
/nix/store/5vrsqlx5fnjdnlwxlf1y3jws9h89a3mx-python3.6-alerta-server-6.3.2
```
