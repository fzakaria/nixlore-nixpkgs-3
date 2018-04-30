From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0+beta17 -> 1.0+beta20
Date: Mon, 30 Apr 2018 16:42:55 +0000
Message-ID: <39726.c385456443@nixpkgs.nixlore.dev>
In-Reply-To: <39726@nixpkgs.nixlore.dev>
References: <39726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39726#issuecomment-385456443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39726&attempt_id=a9ec7f4b-2d24-46b8-8cf3-eaabc10d61d9)

Attempted: jbuilder

Partial log (click to expand)
```
moving /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20/man to /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20/share/man
moving /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20/doc to /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20
shrinking /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20/bin/jbuilder
gzipping man pages under /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20/bin
patching script interpreter paths in /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20
checking for references to /build in /nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20...
/nix/store/a63bpzli1whshg7j7r515b50ljzlf0hi-jbuilder-1.0+beta20
```
