From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: 1.5.2 -> 1.5.3
Date: Mon, 19 Nov 2018 17:24:02 +0000
Message-ID: <50666.c439973842@nixpkgs.nixlore.dev>
In-Reply-To: <50666@nixpkgs.nixlore.dev>
References: <50666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50666#issuecomment-439973842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50666&attempt_id=18d44612-9bbc-4c4f-95ed-6fcf4cc6aa7c)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d06lcfd1bg8layspx2y8snwjwz78p223-epoxy-1.5.3/lib
patching script interpreter paths in /nix/store/d06lcfd1bg8layspx2y8snwjwz78p223-epoxy-1.5.3
checking for references to /build/ in /nix/store/d06lcfd1bg8layspx2y8snwjwz78p223-epoxy-1.5.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/x6swaap6nc10idrqzh65jv9jwyc6p0fb-epoxy-1.5.3-dev
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6swaap6nc10idrqzh65jv9jwyc6p0fb-epoxy-1.5.3-dev/lib
patching script interpreter paths in /nix/store/x6swaap6nc10idrqzh65jv9jwyc6p0fb-epoxy-1.5.3-dev
checking for references to /build/ in /nix/store/x6swaap6nc10idrqzh65jv9jwyc6p0fb-epoxy-1.5.3-dev...
/nix/store/d06lcfd1bg8layspx2y8snwjwz78p223-epoxy-1.5.3
```
