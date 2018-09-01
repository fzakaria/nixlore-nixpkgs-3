From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qcomicbook.
Date: Sat, 01 Sep 2018 21:32:40 +0000
Message-ID: <44074.c417888404@nixpkgs.nixlore.dev>
In-Reply-To: <44074@nixpkgs.nixlore.dev>
References: <44074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44074#issuecomment-417888404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44074&attempt_id=d5ca5f21-1919-487d-a490-e2727ebaf00a)

Attempted: qcomicbook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vkk22ppknnzcr6sn9cq9yidk0wq9l38h-qcomicbook-0.9.1
shrinking /nix/store/vkk22ppknnzcr6sn9cq9yidk0wq9l38h-qcomicbook-0.9.1/bin/qcomicbook
gzipping man pages under /nix/store/vkk22ppknnzcr6sn9cq9yidk0wq9l38h-qcomicbook-0.9.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkk22ppknnzcr6sn9cq9yidk0wq9l38h-qcomicbook-0.9.1/bin
patching script interpreter paths in /nix/store/vkk22ppknnzcr6sn9cq9yidk0wq9l38h-qcomicbook-0.9.1
checking for references to /build in /nix/store/vkk22ppknnzcr6sn9cq9yidk0wq9l38h-qcomicbook-0.9.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/vkk22ppknnzcr6sn9cq9yidk0wq9l38h-qcomicbook-0.9.1
```
