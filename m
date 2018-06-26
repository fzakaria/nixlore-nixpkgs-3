From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp-tip: allow build on Darwin
Date: Tue, 26 Jun 2018 12:50:26 +0000
Message-ID: <42611.c400295917@nixpkgs.nixlore.dev>
In-Reply-To: <42611@nixpkgs.nixlore.dev>
References: <42611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42611#issuecomment-400295917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42611&attempt_id=ce5120f9-172c-4b3a-b83f-43e7513fef23)

Attempted: clisp-tip

Partial log (click to expand)
```
    ^
/private/tmp/nix-build-clisp-2.50pre20171114.drv-0/hg-archive/builddir/gllib/sys/wait.h:131:23: note: expanded from macro '_GL_EXTERN_C'
# define _GL_EXTERN_C extern
                      ^
5 errors generated.
make[1]: *** [Makefile:38: clx.d] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-clisp-2.50pre20171114.drv-0/hg-archive/builddir/clx/new-clx'
make: *** [Makefile:2331: clx/new-clx] Error 2
builder for '/nix/store/ii14xcmi9ih2j70cp1mrxn3v1aq4s927-clisp-2.50pre20171114.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ii14xcmi9ih2j70cp1mrxn3v1aq4s927-clisp-2.50pre20171114.drv' failed
```
