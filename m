From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.9.0 -> 0.10.0
Date: Fri, 07 Sep 2018 19:08:48 +0000
Message-ID: <46331.c419536971@nixpkgs.nixlore.dev>
In-Reply-To: <46331@nixpkgs.nixlore.dev>
References: <46331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46331#issuecomment-419536971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46331&attempt_id=bc27a669-f466-45e3-a9a9-ae871529d81e)

Attempted: ripgrep

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0/man to /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0
shrinking /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0/bin/rg
gzipping man pages under /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0/bin
patching script interpreter paths in /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0
checking for references to /build in /nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0...
/nix/store/m3jc9zyzcaa96sl6rskd4iy28n38gvh7-ripgrep-0.10.0
```
