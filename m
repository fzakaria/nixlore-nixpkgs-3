From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: 1.19.5 -> 1.20
Date: Fri, 30 Nov 2018 02:43:54 +0000
Message-ID: <51262.c443071393@nixpkgs.nixlore.dev>
In-Reply-To: <51262@nixpkgs.nixlore.dev>
References: <51262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51262#issuecomment-443071393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51262&attempt_id=d29b659e-6bf6-4464-b16b-3930eaadda7c)

Attempted: wget

Partial log (click to expand)
```
make[1]: Leaving directory '/build/wget-1.20'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xv06fqy9nx450cvg1qsfkg3y57z1ycl9-wget-1.20
shrinking /nix/store/xv06fqy9nx450cvg1qsfkg3y57z1ycl9-wget-1.20/bin/wget
gzipping man pages under /nix/store/xv06fqy9nx450cvg1qsfkg3y57z1ycl9-wget-1.20/share/man/
strip is /nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xv06fqy9nx450cvg1qsfkg3y57z1ycl9-wget-1.20/bin
patching script interpreter paths in /nix/store/xv06fqy9nx450cvg1qsfkg3y57z1ycl9-wget-1.20
checking for references to /build/ in /nix/store/xv06fqy9nx450cvg1qsfkg3y57z1ycl9-wget-1.20...
/nix/store/xv06fqy9nx450cvg1qsfkg3y57z1ycl9-wget-1.20
```
