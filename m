From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish6: 6.1.0 -> 6.1.1
Date: Thu, 08 Nov 2018 15:32:45 +0000
Message-ID: <49908.c437037940@nixpkgs.nixlore.dev>
In-Reply-To: <49908@nixpkgs.nixlore.dev>
References: <49908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49908#issuecomment-437037940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49908&attempt_id=f591f97c-2f8c-43c0-982b-a977a3769200)

Attempted: varnish6

Partial log (click to expand)
```
/nix/store/l1ahbyvjjaqdm64l635i9cibvxbgkxka-varnish-6.1.1/share/varnish/vmodtool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
/nix/store/l1ahbyvjjaqdm64l635i9cibvxbgkxka-varnish-6.1.1/share/varnish/vsctool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
moving /nix/store/l1ahbyvjjaqdm64l635i9cibvxbgkxka-varnish-6.1.1/sbin/* to /nix/store/l1ahbyvjjaqdm64l635i9cibvxbgkxka-varnish-6.1.1/bin
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzhvs6l31bdarvd71vfacg51ky7nf2db-varnish-6.1.1-dev/lib
patching script interpreter paths in /nix/store/rzhvs6l31bdarvd71vfacg51ky7nf2db-varnish-6.1.1-dev
gzipping man pages under /nix/store/51maj364l66362r4fqib219sk0zpyzph-varnish-6.1.1-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/51maj364l66362r4fqib219sk0zpyzph-varnish-6.1.1-man
/nix/store/l1ahbyvjjaqdm64l635i9cibvxbgkxka-varnish-6.1.1
```
