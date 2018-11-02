From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: add patch to fix CVE-2018-1000802
Date: Fri, 02 Nov 2018 02:13:51 +0000
Message-ID: <49623.c435248933@nixpkgs.nixlore.dev>
In-Reply-To: <49623@nixpkgs.nixlore.dev>
References: <49623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49623#issuecomment-435248933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49623&attempt_id=c5580a64-9c3f-46dd-9fb7-f03c23fd1d31)

Attempted: python27

Partial log (click to expand)
```
/nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15/lib/python2.7/test/test_support.pyo
post-installation fixup
gzipping man pages under /nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15/lib  /nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15/bin
patching script interpreter paths in /nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15
/nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/ln0ymjpkcqw886gaik3idpj2911ay2ka-python-2.7.15
```
