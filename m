From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Sun, 19 Aug 2018 15:02:08 +0000
Message-ID: <45015.c414133591@nixpkgs.nixlore.dev>
In-Reply-To: <45015@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#issuecomment-414133591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45015&attempt_id=10fefbcb-0233-4a1e-9d94-056e4742e312)

Attempted: linbox

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2
shrinking /nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2/lib/liblinbox.so.0.0.0
gzipping man pages under /nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2/lib  /nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2/bin
patching script interpreter paths in /nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2
/nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2/bin/linbox-config: interpreter directive changed from " /bin/bash" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2...
/nix/store/qp4hm51i8jd0q4dy6zd85h9qr6qc88lw-linbox-1.5.2
```
