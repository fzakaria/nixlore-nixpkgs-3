From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: bump to 1.12.0, apply CVE patch, add darwin support
Date: Fri, 23 Feb 2018 19:59:09 +0000
Message-ID: <35417.c368122579@nixpkgs.nixlore.dev>
In-Reply-To: <35417@nixpkgs.nixlore.dev>
References: <35417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35417#issuecomment-368122579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35417&attempt_id=a484c714-6e60-4d35-8db6-73391bd6ed1d)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/yq14skdy3xp00h9f3qvzsqphrlz15h8m-mupdf-1.12.0
checking for references to /build in /nix/store/yq14skdy3xp00h9f3qvzsqphrlz15h8m-mupdf-1.12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/jhg8zzsynrdxbfac50a6igrgr3gwxjwj-mupdf-1.12.0-man
gzipping man pages under /nix/store/jhg8zzsynrdxbfac50a6igrgr3gwxjwj-mupdf-1.12.0-man/share/man/
patching script interpreter paths in /nix/store/jhg8zzsynrdxbfac50a6igrgr3gwxjwj-mupdf-1.12.0-man
checking for references to /build in /nix/store/jhg8zzsynrdxbfac50a6igrgr3gwxjwj-mupdf-1.12.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/3dlm3dxhrwlfxqklwgjlk3dif63v3bxq-mupdf-1.12.0-doc
patching script interpreter paths in /nix/store/3dlm3dxhrwlfxqklwgjlk3dif63v3bxq-mupdf-1.12.0-doc
checking for references to /build in /nix/store/3dlm3dxhrwlfxqklwgjlk3dif63v3bxq-mupdf-1.12.0-doc...
/nix/store/5zvx2lw0j4z9mnj930gg6m0kg7mr2kqp-mupdf-1.12.0-bin
```
