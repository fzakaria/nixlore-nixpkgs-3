From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pencil : fix udev dependency
Date: Mon, 18 Jun 2018 20:26:08 +0000
Message-ID: <42147.c398184132@nixpkgs.nixlore.dev>
In-Reply-To: <42147@nixpkgs.nixlore.dev>
References: <42147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42147#issuecomment-398184132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42147&attempt_id=0d246f12-224a-4aa3-9455-1e91b195cc6d)

Attempted: pencil

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4
shrinking /nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4/opt/Pencil/libffmpeg.so
shrinking /nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4/opt/Pencil/.pencil-wrapped
shrinking /nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4/opt/Pencil/libnode.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4/bin
patching script interpreter paths in /nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4...
/nix/store/3mrq5dw3ni7i60dwjipg6mkas76g0hjf-pencil-3.0.4
```
