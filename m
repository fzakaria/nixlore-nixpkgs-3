From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] qpdf: 6.0.0 -> 7.1.1
Date: Tue, 13 Feb 2018 11:55:01 +0000
Message-ID: <34925.c365245407@nixpkgs.nixlore.dev>
In-Reply-To: <34925@nixpkgs.nixlore.dev>
References: <34925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34925#issuecomment-365245407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34925&attempt_id=f29a6373-8735-48be-ae52-908917fda547)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1
shrinking /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1/bin/qpdf
shrinking /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1/bin/zlib-flate
shrinking /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1/lib/libqpdf.so.18.2.1
gzipping man pages under /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1/share/man/
stripping (with flags -S) in /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1/lib  /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1/bin 
patching script interpreter paths in /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1
checking for references to /tmp/nix-build-qpdf-7.1.1.drv-0 in /nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1...
/nix/store/jflfls3nfrs0674l9w0izjqz8ma7f698-qpdf-7.1.1
```
