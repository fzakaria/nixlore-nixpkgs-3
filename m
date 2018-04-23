From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdf-quench: init at 1.0.5
Date: Mon, 23 Apr 2018 18:51:46 +0000
Message-ID: <39379.c383683230@nixpkgs.nixlore.dev>
In-Reply-To: <39379@nixpkgs.nixlore.dev>
References: <39379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39379#issuecomment-383683230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39379&attempt_id=f21ad9bb-8f0b-4658-a633-399bd273d59d)

Attempted: pdf-quench

Partial log (click to expand)
```
/nix/store/6asy7a27539i79ivw10801zjrfrwsqb6-gtk-doc-1.28/bin/gtkdoc-rebase: line 26: syntax error near unexpected token `'/nix/store/6asy7a27539i79ivw10801zjrfrwsqb6-gtk-doc-1.28/share/gtk-doc/python''
/nix/store/6asy7a27539i79ivw10801zjrfrwsqb6-gtk-doc-1.28/bin/gtkdoc-rebase: line 26: `sys.path.append('/nix/store/6asy7a27539i79ivw10801zjrfrwsqb6-gtk-doc-1.28/share/gtk-doc/python')'
make[2]: *** [Makefile:1160: install-data-local] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-goocanvas-2.0.4.drv-0/goocanvas-2.0.4/docs'
make[1]: *** [Makefile:906: install-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-goocanvas-2.0.4.drv-0/goocanvas-2.0.4/docs'
make: *** [Makefile:497: install-recursive] Error 1
builder for '/nix/store/mdxj08a0bwwpsacqig5knhfxrxqy1hak-goocanvas-2.0.4.drv' failed with exit code 2
cannot build derivation '/nix/store/2j8h88g5pq2s6jn6ck23ns5bdmqzwjja-pdf-quench-1.0.5.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2j8h88g5pq2s6jn6ck23ns5bdmqzwjja-pdf-quench-1.0.5.drv' failed
```
