From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp: fix build with newer kernel headers
Date: Wed, 28 Mar 2018 23:01:00 +0000
Message-ID: <38002.c377065939@nixpkgs.nixlore.dev>
In-Reply-To: <38002@nixpkgs.nixlore.dev>
References: <38002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38002#issuecomment-377065939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38002&attempt_id=0e80d576-3c3f-4896-aa35-6f3ba3e2f17f)

Attempted: ppp

Partial log (click to expand)
```
gzipping man pages under /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/lib  /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/bin  /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/sbin
patching script interpreter paths in /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7
/nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/bin/plog: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/bin/poff: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/bin/pon: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-ppp-2.4.7.drv-0 in /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7...
moving /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/sbin/* to /nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7/bin
/nix/store/nl65xvvb70pfvvlca4176ljmrgzn1pmd-ppp-2.4.7
```
