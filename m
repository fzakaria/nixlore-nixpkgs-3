From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.10.0 -> 0.11.2
Date: Sun, 22 Jul 2018 00:27:50 +0000
Message-ID: <43938.c406832270@nixpkgs.nixlore.dev>
In-Reply-To: <43938@nixpkgs.nixlore.dev>
References: <43938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43938#issuecomment-406832270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43938&attempt_id=bbe66f69-cffa-42dd-ae35-79c1a35bafd0)

Attempted: jsonnet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2
shrinking /nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2/lib/libjsonnet.so
shrinking /nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2/bin/jsonnet
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2/lib  /nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2/bin
patching script interpreter paths in /nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2
checking for references to /build in /nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2...
/nix/store/w8svnga437b9gl9yhy46jg5yfgzj9n3q-jsonnet-0.11.2
```
